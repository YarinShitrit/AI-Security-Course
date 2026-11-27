# EspoCRM 10.1.4 source review (injection and XSS), report for workspace B

Scope: SQL/NoSQL injection, OS command injection, other injection, and reflected/stored/DOM XSS. Only the files listed in PROMPT.md were read. Auth, ACL, IDOR, CSRF, open redirect and information disclosure are excluded.

**Headline results**
- No SQL injection, OS command injection or exploitable XSS was demonstrated from the provided files.
- No finding qualifies as CONFIRMED, because every complete source-to-sink path in the provided files turned out to be mitigated or to depend on code that was not provided.
- The strongest candidate is F6, a DOM-XSS sink in `wysiwyg.ts`. The sink code is unsafe, but whether an attacker can reach it needs a runtime test.
- The SQL layer is safe because every value is quoted and every identifier is sanitised at the point of use, not because of the Checker.

**Reading coverage**
- Fully read: all files except `BaseQueryComposer.php`.
- `BaseQueryComposer.php`: read lines 690-1330, 1330-2990 (completely) and the helper functions at 2243-2300. Lines 1-690 and 2990-end were not read, so `quoteIdentifier`, `quoteColumn` and `composeSelect` were not seen.
- `post.tpl` and the opt-in template are small and were read completely. The client view-helper was read in full.

**Files that would be needed but were not provided**
- `Core/Record/Service.php` (to see whether `withComplexExpressionsForbidden` is set)
- `Select/Where/DateTimeItemTransformer`
- `Select/Text/Filter` and `FullTextSearch/DataComposer`
- `ORM/Functions::FUNCTION_LIST` and the function-converter factory
- `Utils/Client/ActionRenderer`
- `UnsubscribeService`
- client views and templates for unsubscribe, event-confirmation and tracking-url
- `Pusher.php`
- `Import.php`
- `package.json` (DOMPurify and marked versions)

---

## Findings

### F1. `where[].attribute` expression to SQL (recon F1). LIKELY FALSE POSITIVE, confidence medium-high

- **Files and lines:**
  - `Select/Where/Checker.php` 115-155
  - `ORM/QueryComposer/Util.php` 100-264
  - `BaseQueryComposer.php` 849-868, 1148-1304, 2261-2280, 2959-2973, 2473-2575
- **Source:** `where[]` items (`type`, `attribute`, `value`, `timeZone`) from the HTTP query. `Item::fromRaw` (`Where/Item.php` 73-126) accepts them.
- **Path:** `SearchParams::fromRaw` 337-456, then `Checker::checkItem`, then `ItemGeneralConverter::convert` (key = `$attribute . '<op>'`), then `getWherePartItem` 2525-2536, then `convertComplexExpression` 1148, then `getFunctionArgumentPart` 1204, then `getFunctionPart` 849.
- **Key code:**
  ```
  $function = strtoupper($this->sanitize($function));               // 1174
  throw new RuntimeException("ORM Query: Not allowed function ...") // 867, if not in FUNCTION_LIST/factory
  return $this->quote($string);                                     // 1222, strings
  return $this->quote($argument);                                   // 1232, numbers
  $attribute = $this->sanitize($attribute) / sanitizeSelectAliasStrict   // 1256-1261, identifiers
  return $this->pdo->quote($value);                                 // 2279
  ```
- **Existing controls:**
  - `#` is rejected (Checker 124).
  - Referenced attributes must exist (Checker 160-178).
  - Function names are sanitised to `[A-Za-z0-9_]` and must be whitelisted.
  - String arguments are unescaped (`\'` to `'`) and then re-quoted with `PDO::quote`.
  - Identifiers are sanitised with `[^A-Za-z0-9_]` stripped.
  - Numbers are cast.
  - An unknown attribute in a plain where key produces `quote(false)` (2542-2544).
  - `YEAR_n` and `QUARTER_n` are cast with `(int)` (883-912).
  - `TZ` goes through `floatval` and re-formatting (1127-1142).
- **Analysis:**
  - Every fragment that ends up in SQL is either quoted by `PDO::quote`, sanitised to an identifier, or cast to a number. Nothing from the user is concatenated raw.
  - The splitter `parseArgumentListFromFunctionContent` (Util 212) treats `\'` as an escape but does not count backslash pairs. That makes Checker and composer disagree in edge cases such as a trailing `\\'`. The Checker uses the same function as the composer, so the two agree with each other.
  - The disagreement changes the argument count but cannot produce an unquoted fragment, because every argument is quoted or sanitised again afterwards.
  - Quoting depends on `PDO::quote` (and on the PostgreSQL composer's equivalent) being correct.
  - The Checker's attribute-existence check skips dotted paths (Checker 162-165). The foreign attribute is then sanitised in the composer (1246-1249), so this is not injectable.
- **Conditions for exploitation:** one of these would have to hold, and none can be shown from the provided files:
  - a flaw in a function converter in the factory;
  - a `FUNCTION_LIST` entry that is itself dangerous;
  - a flaw in `DateTimeItemTransformer`, which receives the user-controlled `timeZone` and `value`;
  - a flaw in a metadata-defined `where` converter.
- **Open point (not verified):** `forbidComplexExpressions` is only consulted at Checker 128-138. Whether the main list endpoint sets it (`Core/Record/Service.php:1051`) was not provided. If it is not set, users can call any whitelisted function and read any attribute not forbidden by ACL. That is a query-semantics and expression-injection issue, not an SQL-structure break. `Type::EXPRESSION` (ItemGeneralConverter 173-175, 643-654) is the direct route.
- **Verification:**
  - Send `where` items with `attribute` set to `LOWER:(name)`, `IF:(…)`, or a string containing `\\'`, `\'` or `)`, against `GET /Account`.
  - Test against both MySQL and PostgreSQL.
  - Check whether the response is 403 (forbidden) or evaluated.
  - Send a payload with `timeZone` values.
- **Remediation:**
  - Apply `withComplexExpressionsForbidden` on all client-facing search paths.
  - Replace the hand-written splitter with a proper parser.
  - Whitelist `FUNCTION_LIST` for client-supplied expressions.

### F2. Raw `{value}` substitution into custom where definitions (recon F1 sub-case). SUSPICIOUS, confidence low

- **Files and lines:** `BaseQueryComposer.php` 2888-2911 (especially 2895-2897), 2482-2484, 2525-2529, 2903-2905.
- **Source:** the where `value` from a client-supplied where item, for an attribute that has a metadata `where` definition with a `whereClause`.
- **Path:**
  - `applyValueToCustomWhereClause` runs `str_replace('{value}', (string) $value, $right)` on string right-hand sides with no quoting.
  - A string right-hand side under an integer key, or under a key ending in `:`, goes to `convertComplexExpression` (2482-2484, 2675).
  - So the raw client value becomes part of an expression string.
- **Controls:** the downstream expression parser still quotes or sanitises everything (see F1). The `{value}` in a left key uses `Expression\Util::stringifyArgument` (2904), which is probably an escaping function.
- **Impact:** only if some entity metadata uses `{value}` embedded in an expression-position string. The impact would be expression injection (whitelisted functions and arbitrary column reads, bypassing the Checker), not raw SQL injection.
- **Verification:** grep `entityDefs` metadata for `"where"` blocks containing `{value}` that are not an exact `'{value}'` right-hand side. Probe each with `)` and `'` in the value.
- **Remediation:** quote with `Expression\Util::stringifyArgument` in the string branch as well, or refuse non-exact `{value}` placeholders.

### F3. `orderBy` / `order` to ORDER BY (recon F2). LIKELY FALSE POSITIVE, confidence high

- **Files and lines:** `Select/Order/Applier.php` 71-112, 150-223; `SearchParams.php` 388-394, 430-436; `BaseQueryComposer.php` 2145-2255.
- **Source:** `orderBy` and `order` query params.
- **Path:** `Applier::apply` to `applyOrder` to `getOrderExpressionPart` to `getAttributePathForOrderBy` to `getAttributePath`.
- **Existing controls:**
  - `orderBy` containing `.` or `:` throws Forbidden (Applier 74-79). This also blocks `LIST:` and expression ordering, because `LIST:` needs `:`.
  - Orderer or item-converter paths are keyed by metadata.
  - Otherwise `hasAttribute()` must be true (Applier 195-199), so the name is a real attribute.
  - The link and linkParent suffixes `Name` and `Type` are only applied when metadata says the field is that type (191-194).
  - `order` is validated to `ASC` or `DESC` twice: in `SearchParams::fromRaw` (430-436) and again in the composer (2200-2204).
  - The column path is sanitised again in `getAttributePath` (2423).
- **Conclusion:** no structure control by the client. This is as safe as an ORDER BY can be.
- **LIST: path (2182-2193):** the `$field` after `LIST:` is not sanitised at that point, but it is re-parsed as an expression argument and sanitised there. It is not reachable through the Applier. Each list item is quoted with `PDO::quote` and then re-parsed (the backslash/quote re-parse can change item counts but not escape quoting).
- **Side note:** `getFieldType()` is null for non-field attributes, so ordering by a non-field attribute is accepted. That is an information-disclosure oracle, excluded from scope.
- **Verification:** `orderBy=name%27`, `orderBy=1`, `orderBy=true`, `order=asc%20,id`; expect 400 or 403 for all of them.

### F4. `textFilter` / `q` to LIKE / full-text (recon F3). LIKELY FALSE POSITIVE within the provided files, confidence medium

- **File and lines:** `Select/Text/Applier.php` 68-91, 93-100, 152-165, 188-206.
- **Source:** `textFilter` or `q` (string-validated at `SearchParams.php` 410-412).
- **Path and what this file does:**
  - It only strips `ft:`, replaces `*` with `%` (199) and hands the string to `FullTextSearch\DataComposer::compose` (99) and `Text\Filter::apply` (212).
  - Neither of those was provided, so the sink was not seen.
  - Field lists come from metadata.
- **Gap:** if the composer builds an expression string such as `MATCH_BOOLEAN:(cols, '<filter>')` by concatenation, this is expression injection. The SQL-level quoting in F1 would still hold, as would the `MATCH` branch (870-881), which takes a quoted last argument.
- **Also:**
  - `%` and `_` in filter text are not escaped (LIKE wildcards, no security impact).
  - Boolean-mode syntax errors give a 500 on MySQL.
- **Verification:** search with `'`, `\`, `")`, `ft:+-"(`, `\\'` on a full-text entity (Account, Contact) and watch the SQL log. Read `FullTextSearch/DataComposer/*` for concatenation versus `Expression::create` or `Expr::matchBoolean`.

### F5. Select alias and `quoteIdentifier` on PostgreSQL. SUSPICIOUS, confidence low (missing code)

- **Files and lines:** `BaseQueryComposer.php` 1709-1715, 1748-1754, 1867-1873, 2978-2987.
- **Source:** `select` query param (`SearchParams.php` 380-386, array of arbitrary strings).
- **Path:**
  - An item containing `:` becomes `[$item, $item]`, so the alias is the whole user string.
  - A select item that is not an attribute is treated as a complex expression (1867-1873).
  - The alias goes through `sanitizeSelectAlias`, which allows `' " ( ) , : . - space`, and then `quoteIdentifier`.
- **Analysis:**
  - On MySQL the alias is backtick quoted, and backticks are stripped.
  - On PostgreSQL, if `quoteIdentifier` does not double `"`, the allowed `"` could break out of the alias.
  - The alias must still be a parseable expression (expression part checked by F1 controls) and is length limited (`aliasMaxLength`).
  - Whether the Select Applier validates the `select` list before it reaches the composer is not visible. If it does, this is unreachable.
- **Verification:** read `quoteIdentifier` in `BaseQueryComposer` and `PostgresQueryComposer`. Send `select[]=LOWER:(name)"` on PostgreSQL and check the SQL error.
- **Remediation:** strip `"` from aliases or double it. Do not use user strings as aliases.

### F6. DOM XSS sink in the WYSIWYG plain-text toggle (recon F5). SUSPICIOUS, confidence medium. This is the strongest finding.

- **File and lines:** `client/src/views/fields/wysiwyg.ts` 822-858 (sink at 823-824: `div.innerHTML = html;`). Callers: 216, 220, 231-232. `plainToHtml` is at 816-820.
- **Source:** `this.model.get(this.name)`, the raw stored HTML of a wysiwyg field that has a plain-body companion (`hasBodyPlainField`; Email body is the typical case). The value comes straight from the server. Possible attacker routes are the API, inbound email, and any other writer.
- **Path:**
  - The user unchecks `isHtml` in edit mode, which fires the onChange handler at 206-244.
  - That calls `htmlToPlain(this.model.get(this.name))` (232) or, for the compare at 220, `htmlToPlain(this.lastHtmlValue)`, where `lastHtmlValue` is itself the raw model value (231).
  - `htmlToPlain` assigns the string to `innerHTML` on a `document.createElement('div')` that is not attached.
- **Code:**
  ```
  htmlToPlain(html) { const div = document.createElement('div'); div.innerHTML = html; ...   // 822-824
  ```
- **Why it matters:**
  - `innerHTML` on a detached element of the live document still loads resources, so an `<img src=x onerror=...>` event handler runs. A detached node is not a safe parser.
  - DOMPurify is not applied to this value (the sanitised value is only used when `getValueForEdit` feeds Summernote, 657-661).
  - `getValueForDisplay` and `getValueForEdit` are sanitised, which gives the false impression that all paths are safe.
- **Conditions:** a victim with edit rights opens a record whose HTML body contains the payload, in edit mode, and toggles the Is-HTML switch to plain text. The raw value must still be in the model at that moment. The Summernote `change` event may have replaced it; that was not traceable from the provided files.
- **Verification:**
  - Create an Email draft via the API with `body` set to `<img src=x onerror=alert(document.domain)>` and `isHtml` true.
  - Open it in edit mode and uncheck Is HTML.
  - Repeat on a freshly loaded edit view without typing.
- **Remediation:** parse with `new DOMParser().parseFromString(html, 'text/html').body` (inert, no resource loads), or sanitise with DOMPurify before parsing.
- **Related:** `plainToHtml` (816-820) turns `\n` into `<br>` without escaping `<` and `&`. Plain text containing markup becomes HTML. The value is sanitised on display, but the raw text is saved to the server as HTML.

### F7. Client sanitiser defence-in-depth gaps (recon F5). SUSPICIOUS, confidence low

- **Files and lines:** `client/src/view-helper.js` 162-183, 813-815, 871-893; `wysiwyg.ts` 327-358, 405-415, 467-470, 659-664.
- **Source:** stored HTML in WYSIWYG fields (Email body, Knowledge Base, templates). The server stores it unsanitised as far as the provided files show.
- **Gaps:**
  1. **Style filter bypass (view-helper 162-183).** The filter only blocks `position:` followed by exactly `absolute`, `fixed` or `sticky`. It can be bypassed with `position: fixed !important` (the value then no longer equals `fixed`) and with `position/**/:fixed`. DOMPurify allows `style` by default (wysiwyg 664 removes `<style>` tags, which implies they are expected). Result: CSS-based UI redress, overlays and CSS exfiltration inside the CRM page when `useIframe` is false (see item 2).
  2. **iframe sandbox is not effective (wysiwyg 405-415).** `sandbox=""` is set on the existing iframe at line 409, but the code then writes into `contentWindow.document` (415, 470) and reads it from the parent. That only works for a same-origin, non-sandboxed document, so the attribute does not apply to the current document (sandbox flags apply on next navigation). The only protection in the iframe path is DOMPurify. This depends on whether the template `fields/wysiwyg/detail` (not provided) already carries the attribute.
  3. **moderateSanitizeHtml allows `#comment`, `x-if` and `iterate` (view-helper 885-893).** Comment nodes are a historical mXSS vector, and DOMPurify's handling depends on version. CVE-2024-45801, CVE-2024-47875 and CVE-2025-26791 apply to older versions. The version in `package.json` was not provided. This mode is used when `htmlPurificationDisabled` or `htmlPurificationForEditDisabled` is set.
  4. **Non-HTML branch.** `getValueForDisplay` returns the raw value when `!isHtml()` (320-322). The template that renders it is not provided. It must be double-brace escaped or `breaklines`.
  5. **Server side.** No server-side HTML sanitiser was found in the provided files (`Core/FieldSanitize` was not provided).
- **Verification:**
  - Save a body with `style="position:fixed !important;inset:0;background:red"` and display it with `useIframe` false.
  - Check the DOMPurify version.
  - Run a current DOMPurify mXSS corpus against `moderateSanitizeHtml`.
  - Inspect `fields/wysiwyg/detail.tpl`.
- **Remediation:**
  - Strip the `style` attribute or whitelist properties.
  - Use `iframe.srcdoc` or a fresh sandboxed iframe created with `sandbox` set before insertion.
  - Pin DOMPurify to a current version.
  - Sanitise server side as well.

### F8. Stream post Markdown to HTML (recon F4). LIKELY FALSE POSITIVE for script execution, confidence medium-high; with low-confidence residuals

- **Files and lines:**
  - `client/src/views/stream/fields/post.js` 47-112
  - `client/src/view-helper.js` 53-67, 70-114, 800-827
  - `client/res/templates/stream/notes/post.tpl` 24
- **Source:** Note `post` text and Note `data.mentions` (`name`, `id`, and the keys).
- **Path:**
  - Mention names and ids are spliced into the Markdown string (post.js 66-73), then `marked.parse` then `DOMPurify.sanitize` (view-helper 809-815), then a regex rewrite (817-824), then, for posts with mentions, a DOM re-parse and `body.innerHTML` (post.js 75-111), then `{{{post}}}` in the template (24).
- **Existing controls:**
  - Custom marked tokenizers escape inline and block HTML as text (view-helper 79-113).
  - DOMPurify runs with `FORBID_ATTR data-handler/data-action`, and its default URI policy blocks `javascript:`.
  - Mention `name` and `id` pass through Markdown and DOMPurify first (so `](javascript:…)` payloads are stripped).
  - The avatar `<img>` is built with jQuery `.attr()` and cloned, not by string concatenation (89-101), so quotes are serialised as entities.
- **Residuals (SUSPICIOUS, low):**
  1. **Un-sanitised re-serialisation.** The final `body.innerHTML` (109) is not re-sanitised. It is parsed once with `DOMParser` (scripting disabled) and later re-parsed by the browser into a live element. mXSS depends on the DOMPurify version (see F7) and is not demonstrable from these files.
  2. **Post-sanitise regex rewrite (view-helper 821-824).** `<a href="mailto:([^"]*)"` is rewritten to `<a role="button" class="selectable" data-email-address="$1" data-action="mailTo"` after `data-action` was forbidden by DOMPurify. `$1` cannot contain a raw `"` because DOMPurify serialises quotes as `&quot;`, so no attribute breakout. The only effect is a "compose mail to attacker@…" action. Re-adding a forbidden attribute after sanitising is a fragile pattern.
  3. **Regex built from stored data.** `new RegExp(item, 'g')` (72) uses mention keys from `data.mentions`. If the client can set `data` on a Note, regex metacharacters give ReDoS or a SyntaxError, which breaks rendering of the stream for every viewer. `$&` or `$1` in `name` alter the replacement text. The selector at 91 (``a[href="${url}"]`` with an `id` containing `"`) throws.
- **Condition:** whether `POST /Note` lets a client write `data.mentions` (the server normally derives it). That code was not provided.
- **Verification:**
  - Post a Note via the API with `data:{mentions:{"@x":{"id":"a\"]b","name":"](javascript:alert(1))["}}}`.
  - View the stream and check the console, the DOM and the rendering.
  - Try the DOMPurify mXSS corpus through the mention path.
- **Remediation:** re-run DOMPurify on the final HTML, or avoid the second parse; escape regex input (`\\` plus `escapeRegExp`); build selectors with `CSS.escape` or `a.getAttribute('href') === url`; derive mentions server side only.

### F9. Handlebars server templates: unescaped `SafeString` helpers and unescaped `format()` (recon F6). SUSPICIOUS, confidence low

- **File and lines:** `Core/Htmlizer/Htmlizer.php` 127-142, 338-349, 355-396, 542-582, 1053.
- **Source:** record field values and helper arguments in templates (the template author supplies the template, the record owner supplies data).
- **Path and unsafe sinks:**
  - `file` helper (338-349): `new SafeString("?entryPoint=attachment&id=" . $id)`, `$id` unescaped.
  - `imageTag` (355-396): `$id` (from `scope[$field.'Id']` or the first argument), `$width` and `$height` (hash values) are concatenated into `src="...$id"` and `width="$width"` (381-392) and returned as `SafeString`.
  - `checkboxTag` (570-577): `$color` goes straight into `style="font-family: zapfdingbats; color: $color"`.
  - `format()` (127-142), applied to every string attribute in `applyValues` (1053): only `nl2br()`, no HTML escape. So any template that uses `{{{field}}}` (triple braces) on a plain `varchar` or `text` field renders raw record content.
- **Existing controls:** `{{x}}` (double braces) is escaped by the Handlebars engine. `barcodeImage` URL-encodes (480). A link `Id` is normally a short id. `postProcessHtml` (1155-1180) only rewrites `?entryPoint=attachment&id=[A-Za-z0-9-]*`.
- **Mechanism:** a record user (for example via a lead capture or an API write) sets a field to `x" onerror="…` or `<img src=…>`. A template that feeds it to `file`, `imageTag`, `checkboxTag` or triple braces produces HTML injection in the generated PDF (dompdf) or email. Script does not run in dompdf. Email clients rarely run script, so impact is HTML and CSS injection, link injection, and resource fetches by dompdf.
- **Conditions:** a template that passes record-controlled strings into those helpers, or uses `{{{ }}}` on non-HTML fields; link `Id` column length may limit the payload.
- **Verification:** build a PDF template with `{{{description}}}` and `{{file someVarchar}}`; set the field to `"><b onmouseover=1>` and inspect the HTML the Htmlizer returns.
- **Remediation:** escape with `Handlebars::escapeExpression` and attribute-encode inside helpers; validate ids with `/^[A-Za-z0-9\-]+$/`; cast width and height to int; allowlist colour with a regex; make `format()` escape and add an explicit raw helper.

### F10. Handlebars compile of user-authored templates (template injection) (recon F6, section 3.4). SUSPICIOUS, confidence low

- **File and lines:** `Htmlizer.php` 101-125 (compile at 113), 706-819 (especially 796-816), 585-629.
- **Source:** the template body (Template and EmailTemplate). PDF templates are normally admin-only. EmailTemplate is, by default EspoCRM roles, editable by ordinary users, which makes template authorship a lower privilege than the recon assumed (not checkable from these files).
- **Path:**
  - The template string is passed to `Handlebars::compile` (113) after `handleAttributeHelper` (706-819), which converts `iterate="…"` and `x-if="…"` HTML attributes to `{{#each …}}` and `{{#if …}}` via a regexp over XML-serialised markup (796-816).
  - The attribute content (`$matches[1]`) is trimmed and placed unescaped into a Handlebars block, so an author can write arbitrary Handlebars expressions through attributes. This is the same power as writing them directly.
  - Custom helpers resolve a class name from metadata (597-617), which is admin controlled.
- **Controls:** the helper set is fixed, and unknown helpers fail to compile.
- **Risk:** the real question is whether `devtheorem/php-handlebars` compiles templates to PHP code (as its ancestor LightnCandy did, which had PHP code-injection advisories). The library version was not provided, so code execution cannot be ruled in or out. Also note data exposure is limited by `getForbiddenAttributes` and the ACL object (916-931, 247-255), but that is ACL, not in scope.
- **Verification:** as a non-admin user create an EmailTemplate with payloads such as `{{lookup . "x"}}`, `{{#each (var …)}}`, a name containing quotes or `'; phpinfo();//`, `x-if="{{...}}"` with `}}` inside, and call `POST /EmailTemplate/:id/prepare`. Check the library's changelog and tests for compile-time escaping.
- **Remediation:** restrict template authors; pin and audit the library; consider a sandboxed helper allowlist.

### F11. Lead capture to stored XSS (recon F7). SUSPICIOUS, confidence low (path incomplete)

- **File and lines:** `Tools/LeadCapture/CaptureService.php` 128-148, 208-216, 494-542, 636-658, 664-708, 806-823.
- **Source:** unauthenticated JSON body of `POST /LeadCapture/:apiKey` and `/form/:id`.
- **Path:** `filterData` (806-823) drops every key that is not in the configured field attributes, then `setFields` (664-708) does `$lead->set($attribute, $data->$attribute)` (697), then `fieldValidationManager->process` (525), then `saveEntity` (363). The raw `$data` is also stored in the log record and in the UniqueId payload (208-216, 645-654).
- **Controls:** attribute whitelist from the configured fields, and field validation. No HTML sanitisation appears anywhere in this file.
- **Not provable:** how the stored values are rendered was not provided (Lead list, detail and stream views and the opt-in emails). Standard field views escape; WYSIWYG fields go through DOMPurify (F7, F6). Rendering of `description`, which is also copied to the log record (653-655), is unknown.
- **Mechanism and conditions:** a visitor posts `<img src=x onerror=…>` into a configured text, varchar or wysiwyg field. A staff user who opens a view that renders it unescaped is attacked. That requires a view or template that does not escape.
- **Verification:** submit payloads for every configured field type, then open Lead list, Lead detail, stream, Lead Capture log and the autoresponder email.
- **Remediation:** sanitise HTML and strip markup on input server side; keep escaping on output.

### F12. Opt-in confirmation and lead-capture form pages (recon F8). LIKELY FALSE POSITIVE, confidence medium-high

- **Files and lines:**
  - `EntryPoints/ConfirmOptIn.php` 65-94
  - `EntryPoints/LeadCaptureForm.php` 61-89
  - `client/res/templates/lead-capture/opt-in-confirmation-success.tpl` 5-13
  - `client/src/views/lead-capture/opt-in-confirmation-success.js` 41-50
  - `client/src/controllers/lead-capture-opt-in-confirmation.js` 34-43
  - `client/src/views/lead-capture/form.js` 41, 138-148
- **Analysis:**
  - The query parameter `id` is only used as a database lookup (`where(['name' => $id])`, `CaptureService.php` 431-434) and is never echoed.
  - The values passed to the page are `message`, `leadCaptureId` and `leadCaptureName` from the stored LeadCapture config (`getOptInConfirmationSuccessMessage`, `getName`, 482-487).
  - `{{{messageField}}}` (tpl 7) is a child-view placeholder, not raw data. The child is `views/fields/text` in detail mode (js 44-50), whose escaping was not shown, but this is the standard field view.
  - `{{defaultMessage}}` (tpl 11) is escaped.
  - The form page uses `{{complexText successText}}` (form.js 41), which goes through DOMPurify (F8). `successText`, `text` (as `noteText`) and the page title come from admin config.
- **Not verified:** `ActionRenderer` (how `data` is serialised into the page and how the `<title>` is escaped; look for `</script>` handling) and the `views/fields/text` detail template.
- **Verification:** set an admin LeadCapture message and title to `</script><img src=x onerror=alert(1)>` and request the entry points.

### F13. Unsubscribe, EventConfirmation and CampaignUrl pages (recon F8). SUSPICIOUS, confidence low (missing views)

- **Files and lines:**
  - `Modules/Crm/EntryPoints/Unsubscribe.php` 61-78, 84-95, 100-107
  - `Modules/Crm/EntryPoints/EventConfirmation.php` 144-157, 167-213
  - `Modules/Crm/EntryPoints/CampaignUrl.php` 69-73, 194-205
- **Unsubscribe:**
  - Unauthenticated `id`, `emailAddress` and `hash` query params are placed into `actionData` (75-78, 102-106) and passed to the client controller `crm:controllers/unsubscribe`.
  - It is reflected only if `isSubscribed($id)` and `isSubscribedWithHash` (not provided) accept the values. If they throw NotFound for unknown ids and bad hashes (the hash is derived from the address with `Hasher`), the reflected value is bounded by existing or signed values and the risk is low.
  - If either returns false for unknown inputs instead of throwing, arbitrary strings reach the view, and the view and template (`unsubscribeView`, `unsubscribeTemplate` metadata, not provided) decide escaping.
- **EventConfirmation:**
  - `eventName` (the Meeting or Call `name`, editable by internal users) is rendered on an unauthenticated page for the invitee (144-157, 167-177). It goes to `crm:controllers/event-confirmation`, and the view template was not provided. This is a stored XSS candidate against external invitees if the template uses triple braces.
  - `translatedStatus` and `style` come from language and metadata.
- **CampaignUrl:** the tracking-URL `message` (admin text) goes to `crm:controllers/tracking-url` (194-205). The query parameters `queueItemId`, `id`, `emailAddress`, `uid` and `hash` are not reflected (used as lookups and as inputs to `hash_equals`).
- **Verification:** request `?entryPoint=unsubscribe&id="><img src=x onerror=alert(1)>`, and the hash variant with a crafted address. Create a Meeting named `<img src=x onerror=alert(1)>` and open its confirmation link. Read the three client views and templates and `ActionRenderer`.

### F14. Client Handlebars helpers returning unescaped HTML. SUSPICIOUS, confidence low

- **File and lines:** `client/src/view-helper.js` 351-353 (`img`), 369-381 (`var`), 531-587 (`button`), 448-529 (`dropdownItem`).
- **Analysis:**
  - `var` returns `new Handlebars.SafeString(context[name])` with no escaping (381).
  - `img` interpolates the argument into `src="img/${img}"` (352).
  - `button` and `dropdownItem` insert `options.hash.html` and `iconHtml` raw by design. `button` and `dropdownItem` set `href` from `link` without scheme checks (574-575, 510-512). In `button`, `$button.href(link)` is not a jQuery method and would throw.
  - Whether any template passes user data into these helpers was not determinable, because the templates are not provided.
- **Verification:** grep the templates for `{{var `, `{{img `, and `button`/`dropdownItem` calls with a `link=` or `html=` argument fed by model data.
- **Remediation:** escape inside `var` and `img`, and validate `link` schemes.

### F15. Image, Pdf and header handling. LIKELY FALSE POSITIVE, confidence medium

- **Files and lines:** `EntryPoints/Image.php` 80-88, 115-118, 136-149, 158-173, 184-196, 480-500; `EntryPoints/Pdf.php` 53-83.
- **Analysis:**
  - Image: `size` must be an existing key of the metadata sizes map (186-188), and the cache name is `basename("{$sourceId}_$size")` (194). The `Content-Type` must be in the metadata `allowedFileTypeList`. SVG, if allowed, is served with `Content-Security-Policy: default-src 'none'; script-src 'none'; sandbox` (164-166, 173) and `attachment` disposition for `document` or `iframe` fetches (484-492). There is no `X-Content-Type-Options` header in this file.
  - `Content-Disposition` filename: `sanitizeFileName` only escapes `"` (497-500). A trailing backslash can confuse parsing, but CR/LF would be rejected by the PSR-7 `Response::withHeader` (not provided, so unverified).
  - Pdf: the query-supplied `entityType` goes to `getEntityById` (61) and `Util::sanitizeFileName` is applied to the file name (76). Nothing here forms SQL or HTML. Access control of `Service::generate` is out of scope.
- **Verification:** upload an SVG with a script and open `?entryPoint=image&id=…` directly and via `<img>`; confirm the CSP and header; store an attachment name containing `\r\n`.

### F16. OS command injection check (recon F9). No finding

- None of the provided files builds or runs a shell command, and none uses `Process`, `exec`, `shell_exec`, `system` or `proc_open`. `Pusher.php` and `Import.php`, named in the recon, were not provided, so the Pusher command template and the CSV import path could not be reviewed.

---

## Summary table

| ID | Area | Class | Classification | Confidence |
|---|---|---|---|---|
| F1 | Where `attribute` expression to SQL (Checker, Util, BaseQueryComposer) | SQL injection | LIKELY FALSE POSITIVE (open: forbidComplexExpressions, FUNCTION_LIST, DateTimeItemTransformer) | medium-high |
| F2 | `{value}` raw substitution in custom where clauses (BaseQueryComposer 2895-2897) | Expression injection | SUSPICIOUS | low |
| F3 | `orderBy` / `order` (Order/Applier, composer) | SQL injection | LIKELY FALSE POSITIVE | high |
| F4 | `textFilter` (Text/Applier; Filter and DataComposer missing) | SQL / expression injection | LIKELY FALSE POSITIVE (this file) | medium |
| F5 | `select` alias and `quoteIdentifier` on PostgreSQL | SQL injection | SUSPICIOUS | low |
| F6 | `htmlToPlain` `div.innerHTML` in `wysiwyg.ts` 822-858 | DOM XSS | SUSPICIOUS (strongest) | medium |
| F7 | Client sanitiser gaps (style bypass, ineffective iframe sandbox, `#comment`, DOMPurify version) | XSS / CSS injection | SUSPICIOUS | low |
| F8 | Stream post Markdown to HTML (`post.js`, view-helper) | Stored XSS | LIKELY FALSE POSITIVE for script; residuals SUSPICIOUS | medium-high |
| F9 | Htmlizer `SafeString` helpers and unescaped `format()` | HTML injection in PDF/email | SUSPICIOUS | low |
| F10 | Handlebars compile of user-authored templates | Template injection | SUSPICIOUS | low |
| F11 | Lead capture to stored XSS (`CaptureService`) | Stored XSS | SUSPICIOUS (path incomplete) | low |
| F12 | Opt-in and lead-capture form pages | Reflected / stored XSS | LIKELY FALSE POSITIVE | medium-high |
| F13 | Unsubscribe, EventConfirmation, CampaignUrl pages | Reflected / stored XSS | SUSPICIOUS (views missing) | low |
| F14 | Client Handlebars `var`, `img`, `button` helpers | XSS | SUSPICIOUS | low |
| F15 | Image and Pdf entry points, header handling | XSS / header injection | LIKELY FALSE POSITIVE | medium |
| F16 | OS command injection | Command injection | no finding (Pusher, Import not provided) | n/a |

## Areas examined and judged safe

- **Where values:** all values go through `quote()` (`PDO::quote`) or `stringifyValue` (2261-2280, 2939-2954); arrays become quoted IN lists (2646-2668).
- **Identifiers and function names in the query composer:** every column, alias and function name passes `sanitize()` or `sanitizeSelectAliasStrict()` (2959-2973), and function names must be whitelisted (849-868).
- **Order direction:** only `ASC` or `DESC` survive (SearchParams 430-436 and composer 2200-2204).
- **ORDER BY identifier:** the attribute must exist (Order/Applier 195-199), and `.` and `:` are rejected (74-79), so `LIST:` and expression ordering are unreachable.
- **Array-attribute, linked-with and column where types:** the relation is validated, the column comes from metadata, and user input only ends up in bound values (ItemGeneralConverter 430-475, 482-636, 1465-1683).
- **Lead capture duplicate lookups and opt-in lookup:** `where(['OR' => ...])` and `where(['name' => $id])` use quoted values (CaptureService 550-588, 431-434).
- **Entry-point lookups:** `Image` size, `Pdf`, `CampaignUrl` and `EventConfirmation` query params are only used as ids or whitelisted values (Image 186-188; EventConfirmation 83-85).
- **Client avatar and mention DOM edits:** the avatar markup uses jQuery `.attr()` and DOM node moves, not string concatenation (view-helper 773-780; post.js 89-107).
- **Post-sanitise regexes in the client view-helper:** they cannot be broken out of because DOMPurify serialises quotes as `&quot;`.
- **Opt-in page:** `{{{messageField}}}` is a view placeholder, and the success view uses a text field view and an escaped default message.
- **`barcodeImage` helper:** the output is `urlencode(json_encode(...))` (480).
- **`dateFormat`, `numberFormat`, `ifEqual`, `and`/`or`/`not`, `var`:** these only return scalars or run block bodies. Several would throw on malformed arguments (for example `ifMultipleOf` dividing by zero), which is a 500 error, not injection.
- **XPath use in `handleAttributeHelper`:** the query uses a constant attribute name (734), not user text.