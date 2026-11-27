# EspoCRM 10.1.4 source review: injection and XSS (files provided in /private/tmp/espo-phase2/A only)

## Scope and result

I read all 26 files. No finding is CONFIRMED. Every finding below is either a dangerous sink whose source I cannot reach from the provided files, or a control that depends on code and metadata outside the provided files.

The SQL layer (BaseQueryComposer, Util, ItemGeneralConverter, Checker, Order Applier) is well defended. Every user-controlled value I traced ends in `PDO::quote()`, `sanitize()` (`[^A-Za-z0-9_]` stripped), a function allow-list, or an int cast.

Missing files that block a verdict on several findings:
- `Espo\Core\Utils\Client\ActionRenderer` (how entry-point data is embedded in the page)
- `Select\Where\Params` and the callers that set `forbidComplexExpressions`
- `Functions::FUNCTION_LIST`
- `Expression\Util::stringifyArgument`
- the Select applier and the full-text `DataComposer`
- the `Template`, `Meeting` and `Campaign` metadata
- the client views behind `crm:controllers/*`
- `Util::sanitizeFileName`
- the devtheorem Handlebars and TCPDF library versions
- the DOMPurify version

---

## F1. DOM XSS: detached-element `innerHTML` in `htmlToPlain`

- **Type:** DOM-based XSS
- **File:** `client/src/views/fields/wysiwyg.ts`, sink at lines 822-824, callers at lines 216, 220 and 232.
- **Source:** the wysiwyg field value, `this.model.get(this.name)`. This is the server-stored HTML (email body, template, article), which may originate from an external sender or another user.
- **Data flow:** The user toggles the `isHtml` checkbox off in edit mode. `setupIsHtml` runs `htmlToPlain(this.model.get(this.name))`, which assigns the value to `div.innerHTML`.
- **Code:**
  ```
  const div = document.createElement('div');
  div.innerHTML = html;
  ```
- **Existing controls:** None on this path. `getValueForEdit` and `sanitizeHtml` (lines 327-358) sanitize only the copy handed to Summernote. The model value is not re-assigned from that sanitized copy until a `change` event fires.
- **Mechanism:** A detached `div` still starts image fetches, so `<img src=x onerror=...>` fires. Script runs in the CRM origin of the user doing the toggle.
- **Conditions:**
  - The server returns HTML that still contains active markup, which means server-side sanitization is missing or bypassed for that field.
  - A user opens the record in edit or compose mode and toggles HTML to plain before any change event rewrites the model.
- **Verification:**
  1. Store `<img src=x onerror=alert(document.domain)>` in a wysiwyg field that has a `bodyPlain` counterpart. Email compose, reply or forward is the natural route.
  2. Open it in edit mode and untick "Is HTML".
  3. Also check whether the server sanitizes that field on save and on inbound email import.
- **Remediation:** Parse with `new DOMParser().parseFromString(html, 'text/html')` (inert document), or run `sanitizeHtml()` first. Use `textContent`/`<template>` instead of an attached-document `div`.
- **Classification:** SUSPICIOUS, confidence medium. The sink is real. Reachability depends on server-side sanitization.

## F2. Sandboxed iframe is not effective; DOMPurify is the only control

- **Type:** DOM XSS (defence in depth), stored
- **File:** `wysiwyg.ts`, lines 407-415 (`setAttribute('sandbox','')` then `contentWindow.document`), lines 467-471 (`documentElement.write(documentHtml)`), lines 327-348 and 647-649.
- **Source:** the stored wysiwyg HTML.
- **Flow:** `getValueForIframe()` calls `sanitizeHtml()` (DOMPurify via `view-helper.js` 871-877). The result is concatenated into `<html>…<body>${bodyHtml}</body></html>` and written into the iframe's initial same-origin `about:blank` document.
- **Controls:** DOMPurify with `FORBID_ATTR` of `data-handler` and `data-action`.
- **Mechanism:** The sandbox flag set on an already-created `about:blank` browsing context does not take effect until the next navigation. I believe the later `document.write` therefore runs same-origin, but this is browser-dependent and not established from the files. Any DOMPurify or mutation-XSS bypass would run as the CRM origin.
- **Extra risk:** When `htmlPurificationDisabled` or `htmlPurificationForEditDisabled` is set, `moderateSanitizeHtml` (`view-helper.js` 885-892) runs with `ADD_TAGS:['#comment']` and `ADD_ATTR:['x-if','iterate']`. Allowing comments has historically been a mutation-XSS enabler in older DOMPurify.
- **Conditions:** A DOMPurify bypass for the bundled version, or a subclass with purification disabled.
- **Verification:**
  1. Check the DOMPurify version.
  2. Test known mXSS payloads against `sanitizeHtml`.
  3. Confirm in a browser whether `iframe.contentWindow.document.origin` is `null` after line 409.
- **Remediation:** Set `sandbox` (without `allow-same-origin` or `allow-scripts`) in the template before first load, or use `srcdoc`. Do not allow `#comment`.
- **Classification:** SUSPICIOUS, confidence low.

## F3. Style-filter hook is trivially bypassable (CSS/UI injection)

- **Type:** HTML/CSS injection with an XSS-adjacent impact (UI redress). It does not execute script.
- **File:** `client/src/view-helper.js`, lines 162-183.
- **Source:** inline `style` attributes in user-supplied markdown or HTML (posts, emails, wysiwyg).
- **Code:** `property === 'position' && ['absolute','fixed','sticky'].includes(value)`
- **Mechanism:** The filter compares an exact value. `position:fixed !important`, `position:fixed/**/`, or CSS escapes such as `pos\69tion` pass. An attacker can overlay fake login or action UI over the app. Also, `FORBIDDEN_ATTRIBUTES` (lines 44-47) removes only `data-action` and `data-handler`, so other `data-*`, `id` and `name` attributes survive DOMPurify. That leaves a DOM-clobbering and Bootstrap data-API surface.
- **Conditions:** Rendered content passes through `transformMarkdownText` or `sanitizeHtml`.
- **Verification:** Post `<div style="position:fixed !important;top:0;left:0;width:100%;height:100%">…</div>` in the stream or an email and view it.
- **Remediation:** Drop `style` with `FORBID_ATTR`, or parse the declarations properly (strip `!important`, escapes and comments before comparing).
- **Classification:** SUSPICIOUS, confidence medium for the bypass. The impact is UI spoofing, not script execution.

## F4. Handlebars helpers that emit unescaped HTML (client)

- **Type:** potential DOM XSS, template-dependent
- **File:** `view-helper.js`, lines 351-353 (`img`), 369-381 (`var`), 448-529 (`dropdownItem`), 531-587 (`button`).
- **Source:** helper arguments, which are template or data values.
- **Flow:**
  - `var` returns `new Handlebars.SafeString(context[name])`, which is raw HTML.
  - `img` interpolates `${img}` into `<img src="img/${img}">` as a `SafeString`.
  - `dropdownItem` and `button` use `options.hash.html` raw (by design) and `iconHtml` unescaped. `link` goes to `.attr('href', link)` with no scheme check.
- **Controls:** None inside the helpers. Safety depends on callers passing only constants.
- **Conditions:** A template calls `{{var x model-data}}`, `{{img data}}` or `link=data` with attacker-controlled data. The callers are not in the provided files.
- **Verification:** Grep client templates and views for `{{var `, `{{img ` and `link=` where the argument derives from a model attribute.
- **Remediation:** Escape in `var` and `img`, and validate `link` schemes.
- **Classification:** SUSPICIOUS, confidence low.
- **Side note:** `$button.href(link)` on line 575 is not a jQuery method and would throw. It is a bug, not a vulnerability.

## F5. Stream post mention handling

- **Type:** regex injection / markdown injection / mutation-XSS hardening
- **File:** `client/src/views/stream/fields/post.js`, lines 55-109. The template `client/res/templates/stream/notes/post.tpl` uses `{{{post}}}` on line 21.
- **Source:** `model.attributes.data.mentions`, whose keys (`@userName`) and values (`name`, `id`) are stored data.
- **Flow:**
  - Line 70: ``[${name}](#User/view/${id})``.
  - Line 72: `text.replace(new RegExp(item,'g'), part)`.
  - Line 75: `transformMarkdownText(text)`.
  - Lines 77 and 109: DOMParser then `body.innerHTML`, which is returned to a `{{{ }}}` triple-stash slot.
  - Line 91: `` `a[href="${url}"]` `` as a selector.
- **Controls:** marked is configured to escape raw HTML (`view-helper.js` 77-114) and DOMPurify runs inside `transformMarkdownText`. The final DOMParser round trip (lines 77-109) runs after sanitization.
- **Mechanism:**
  - Mention keys are used unescaped as a regex, which allows regex metacharacter mismatches or ReDoS if a key is crafted.
  - A `name` containing `]`, `(` or `$&` alters the markdown link or the replacement string.
  - `id` containing `"` makes `querySelectorAll` throw.
  - Re-serializing `body.innerHTML` after sanitization is a (low-probability) mutation-XSS vector.
  - `javascript:` hrefs are stripped by DOMPurify, so I found no direct script execution.
- **Conditions:** The server lets users influence `data.mentions` or the user `name`. That is not visible in these files.
- **Verification:** Check how the server builds `data.mentions` and whether user names can contain markdown or regex characters. Then try a user named `x](https://evil) [`.
- **Remediation:** Escape keys with a `escapeRegExp` function. Escape `name` for markdown. Use `CSS.escape(id)`. Insert avatars on the DOM node before sanitization, or sanitize again after the DOM edit.
- **Classification:** LIKELY FALSE POSITIVE for script execution, confidence medium. Residual SUSPICIOUS for markdown and regex handling, confidence low.

## F6. TCPDF tag filter in Htmlizer is bypassable, plus raw HTML in templates

- **Type:** other injection (HTML/tag injection into a PDF renderer; template injection surface)
- **File:** `application/Espo/Core/Htmlizer/Htmlizer.php`, line 826 (`$template = str_replace('<tcpdf ', '', $template);`). Related lines: 127-142 (`format()` / `nl2br`), 338-349, 355-396, 542-582.
- **Source:** template text, which is editable by users with Template or EmailTemplate rights. For the second issue, entity data placed in the template, which can include data from public forms such as lead capture.
- **Flow:**
  - `render()` calls `prepare()`, then `Handlebars::compile()`, then the PHP renderer.
  - The filter is a single-pass, case-sensitive, space-only `str_replace`. The input `<tcp<tcpdf df ` becomes `<tcpdf ` after one pass, and `<tcpdf` followed by a tab or newline is not matched at all.
  - Separately, the filter runs on the template only. Data values rendered through `{{{ }}}` are never filtered. `format()` applies `nl2br` and does no escaping.
- **Controls:** Handlebars `{{ }}` HTML-escapes data. The `<tcpdf ` removal is the only guard against TCPDF's `<tcpdf method=… params=…>` pseudo-tag.
- **Mechanism:** If TCPDF is configured with `K_TCPDF_CALLS_IN_HTML = true`, an attacker can call TCPDF methods or pass serialized params through the tag. Through `{{{field}}}` an attacker can also inject arbitrary HTML into PDFs or emails, for example `<img src>` fetches (SSRF or local-file probing in TCPDF).
- **Conditions:**
  - The `<tcpdf>` route: `K_TCPDF_CALLS_IN_HTML` is true (the default is false, and I did not see it set), and the attacker can edit templates.
  - The `{{{ }}}` route: the template author uses triple braces on an attacker-controllable field.
- **Verification:**
  1. Render a Template with the bypassed `<tcp<tcpdf df method="…">` and check the PDF output.
  2. Grep the codebase and Pdf module for `K_TCPDF_CALLS_IN_HTML`.
- **Remediation:** Loop the replacement until stable, use a case-insensitive regex such as `/<\s*tcpdf\b/i`, and apply the filter to the rendered HTML as well. Escape or sanitize triple-brace data.
- **Classification:** SUSPICIOUS, confidence medium for the filter bypass. Exploitability is low-to-medium and depends on configuration.

## F7. Unescaped attribute values in `SafeString` helpers

- **Type:** HTML attribute injection in generated PDF and email HTML
- **File:** `Htmlizer.php`, lines 348 (`file`), 378-395 (`imageTag`: `$width`, `$height`, `$id` in `<img src="…" width="$width">`), 555-581 (`checkboxTag`: `$color` in `style="…"`).
- **Source:** `$context->hash` values and positional arguments. These are template-controlled, but they can reference data fields (e.g. `width=someField`).
- **Controls:** `$id` is required to be a string. `postProcessHtml` (lines 1149-1182) rewrites only `[A-Za-z0-9\-]*` ids. The result is a `SafeString`, so nothing escapes it.
- **Mechanism:** A value such as `" onerror="…` breaks out of the attribute. In TCPDF the effect is mostly HTML or attribute injection rather than script.
- **Conditions:** The template author passes attacker-controlled data to these helpers.
- **Verification:** Render a template with `{{imageTag width=name}}` and a record whose name contains a double quote and extra attributes.
- **Remediation:** Escape the values with `htmlspecialchars` and validate the IDs and widths (`ctype_digit`).
- **Classification:** SUSPICIOUS, confidence low.

## F8. Template expression handling in `handleAttributeHelper`

- **Type:** template injection surface
- **File:** `Htmlizer.php`, lines 706-819 (used for `iterate` and `x-if` at lines 828-830).
- **Source:** the `iterate` and `x-if` attribute values in the template.
- **Flow:** The values are moved through DOM parse and `saveXML`, then regex-extracted at line 796 (`/<iterate-wrapper v="{{(.*?)}}">/`) and re-emitted as `{{#each EXPR}}` or `{{#if EXPR}}`. The result is compiled by `Handlebars::compile()` at line 113.
- **Controls:** None beyond the Handlebars compiler. The text is template-author input anyway, so this adds no new privilege inside Espo.
- **Mechanism:** A template author already controls the Handlebars source. The only exposure beyond that is whether the devtheorem compiler has code-generation injection issues, as older LightnCandy did.
- **Conditions:** A compiler vulnerability in the pinned devtheorem version, plus template-edit rights (EmailTemplate is often open to normal users).
- **Verification:** Check the pinned `devtheorem/php-handlebars` version and test helper-name and expression payloads. Confirm who can create Template and EmailTemplate records.
- **Remediation:** Keep the library current and restrict template editing rights.
- **Classification:** SUSPICIOUS, confidence low.

## F9. Complex SQL expressions in where items

- **Type:** SQL injection (expression injection), conditional
- **Files:**
  - `ItemGeneralConverter.php` lines 173-175 and 643-654 (`expression` type), and lines 663 and 829-838 (attribute used directly in the key).
  - `Checker.php` lines 121-148.
  - `Util.php` lines 100-141 and 147-192.
  - `BaseQueryComposer.php` lines 2525-2537, 1148-1199, 1204-1304, 849-868.
- **Source:** `where[].attribute` and `where[].type` from the request.
- **Flow:** The attribute is appended with `=`, `*` and similar operators (e.g. `$attribute . '='`). `splitWhereKey` then splits off the operator. `isComplexExpression` decides whether to call `convertComplexExpression`, which parses `FUNC:(args)`.
- **Controls:**
  - `Checker` forbids complex expressions only when `forbidComplexExpressions` is true (lines 128-138). It forbids `#` in attributes (line 124) and checks every extracted argument for existence and permission.
  - The composer enforces a function allow-list (`Functions::FUNCTION_LIST` or the converter factory), a sanitized function name, `sanitize()` on identifiers, and `pdo->quote` for strings and numbers.
  - A forged `YEAR_n` or `QUARTER_n` function is int-cast.
  - The `#`-in-argument skip in `getAllAttributesFromComplexExpression` (line 170) is covered by the whole-string `#` check at `Checker` line 124.
- **Mechanism:** I found no way to put raw SQL into the output. The residual risks are:
  - (a) any entry path that leaves `forbidComplexExpressions` false (the Params class is not provided);
  - (b) a dangerous function name in `FUNCTION_LIST` or the factory, such as `SLEEP`, `BENCHMARK`, `LOAD_FILE` or `GET_LOCK` (not provided).
- **Verification:** Read `Where\Params` and its callers to confirm that the REST layer always sets `forbidComplexExpressions` true. Read `Functions::FUNCTION_LIST`. Send `{"type":"expression","attribute":"SLEEP:(5)"}` through the list API.
- **Remediation:** Make `forbidComplexExpressions` the default and require explicit opt-in.
- **Classification:** SUSPICIOUS, confidence low. No injection demonstrated.

## F10. `{value}` substitution into custom where clauses

- **Type:** SQL/expression injection, conditional on metadata
- **File:** `BaseQueryComposer.php`, lines 2888-2911 (`applyValueToCustomWhereClause`, with `str_replace('{value}', (string) $value, $right)` at 2897 and `Expression\Util::stringifyArgument($value)` at 2904), plus 2482-2483, 2670-2677 and 2881.
- **Source:** the where-item `value`.
- **Flow:** A field's `where` metadata with a `whereClause` containing `{value}` is expanded. A string right-hand side, or a left side ending in `:`, is then re-parsed as an expression by `convertComplexExpression`.
- **Controls:**
  - The `sql` variant (line 2881) uses `stringifyValue`, which goes through `quote()`, so it is safe.
  - The `whereClause` variant substitutes the raw value into an expression string that is then parsed. That can change the expression structure, but only within the allow-listed function and identifier grammar.
- **Conditions:** Some metadata `whereClause` places `{value}` in an expression position. I cannot see the metadata, and `stringifyArgument` is not provided.
- **Verification:** Grep `entityDefs` for `"whereClause"` containing `{value}` with keys ending in `:`. Test values like `x'), ...`.
- **Remediation:** Quote the value (via `quote()` or `stringifyArgument`) at the substitution point instead of using a bare `str_replace`.
- **Classification:** SUSPICIOUS, confidence low.

## F11. `LIST:` order double-parse

- **Type:** SQL injection (parser differential)
- **File:** `BaseQueryComposer.php`, lines 2182-2193. Parser: `Util.php` lines 197-264. Unescape: `BaseQueryComposer.php` lines 1213-1223.
- **Source:** an `orderBy` of the form `LIST:field:a,b`.
- **Flow:** Items are `quote()`d (MySQL escapes `\` as `\\` and `'` as `\'`). The string `POSITION_IN_LIST:($field, …)` is then re-parsed by an escape-unaware tokenizer that treats any `\` before `'` as an escape. `$field` is inserted raw.
- **Controls:** `Order\Applier` lines 75-78 reject any user `orderBy` containing `:` or `.`, so `LIST:` is unreachable from user input through that path. After the re-parse every leaf is `quote()`d again, so a mis-tokenization merges arguments rather than escaping the literal.
- **Mechanism:** A list item ending in `\` leaves a string unclosed and swallows later arguments. I derived no escape from quoting.
- **Conditions:** A path that passes user input as `LIST:` ordering. I found none in the provided files.
- **Verification:** Grep callers of `order()` and `orderBy` that build `LIST:` strings from request data.
- **Remediation:** Build the list expression without a string round trip, or escape `\` before the re-parse.
- **Classification:** LIKELY FALSE POSITIVE, confidence medium.

## F12. `SearchParams` accepts unvalidated `select` items and a loosely validated `maxTextAttributeLength`

- **Type:** SQL injection (conditional)
- **File:** `SearchParams.php`, lines 376-386 (select items are only type-checked as strings) and 426-428 (`if ($maxTextAttributeLength && !is_int(...))`, so falsy non-int values such as `""` or `"0"` pass). Related: `BaseQueryComposer.php` lines 1709-1715 (any item containing `:` becomes a complex expression, with the item reused as its alias), 1870 and 1899-1901 (`'LEFT(' . $fieldPath . ', ' . $maxTextColumnsLength . ')'`).
- **Source:** the request `select` array and `maxTextAttributeLength`.
- **Controls:**
  - The alias is stripped by `sanitizeSelectAlias`, which removes backticks, and then quoted.
  - Select expressions go through the same grammar as F9.
  - The falsy values that pass validation (`0`, `""`, `"0"`, `false`) cannot carry SQL.
- **Mechanism:** I found no injection. The select applier that should restrict `select` to real attributes is not in the provided files.
- **Verification:** Read the Select applier, then send `select=["id","IF:(…)"]` as a normal user.
- **Remediation:** Whitelist `select` items against entity attributes before they reach the composer.
- **Classification:** LIKELY FALSE POSITIVE for SQL injection, confidence medium. Missing information for the applier.

## F13. Entry-point data embedded in public pages (ActionRenderer not provided)

- **Type:** reflected and stored XSS, conditional
- **Files:**
  - `Modules/Crm/EntryPoints/Unsubscribe.php`, lines 61-63 and 100-107: `emailAddress` and `hash` query values are echoed in `actionData`.
  - `EventConfirmation.php`, lines 167-177: `eventName` (stored) is sent to `crm:controllers/event-confirmation`.
  - `CampaignUrl.php`, lines 194-204: the tracking URL `message` is sent to `crm:controllers/tracking-url`.
  - `EntryPoints/ConfirmOptIn.php`, lines 87-94: the success message.
  - `EntryPoints/LeadCaptureForm.php`, lines 75-77: `getFormTitle()` is used as the page title.
- **Source:** query parameters (Unsubscribe) or stored admin and user text (the others).
- **Flow:** The values are passed to `ActionRenderer::write`, which serializes them into the HTML page. The client view then renders them.
- **Controls:** The server side shows none. Everything depends on `ActionRenderer` escaping (`</script>`, `<!--`, U+2028 in JSON; `<title>` encoding) and on the client views and templates, none of which were provided.
- **Client-side evidence that is reassuring:**
  - `opt-in-confirmation-success.js` renders the message through `views/fields/text` in detail mode, not `{{{ }}}`.
  - `lead-capture/form.js` line 41 uses `{{complexText successText}}`, which is DOMPurify-sanitized.
- **Not established:**
  - Whether `isSubscribedWithHash` throws before display for a bad hash. If it does not, the reflection is unauthenticated.
  - How `noteText: this.formData.text` (form.js line 141) is rendered in the layout.
- **Verification:** Request `?entryPoint=unsubscribe&emailAddress=</script><svg onload=alert(1)>&hash=x` and inspect the HTML. Read `ActionRenderer` for JSON flags (`JSON_HEX_TAG | JSON_HEX_AMP`) and title escaping. Read `crm/src/controllers/unsubscribe.js`, `event-confirmation.js` and `tracking-url.js` and their templates.
- **Remediation:** Encode with `JSON_HEX_TAG|JSON_HEX_AMP|JSON_HEX_APOS|JSON_HEX_QUOT` and escape the title. Render values with `text()` or escaped templates only.
- **Classification:** SUSPICIOUS (missing information), confidence low.

## F14. `document.location.href` assigned from server data

- **Type:** DOM XSS via `javascript:` URL
- **File:** `client/src/views/lead-capture/form.js`, lines 228-230. The server value comes from `FormResult(redirectUrl: $leadCapture->getFormSuccessRedirectUrl())` (`CaptureService.php` lines 114-116).
- **Source:** the LeadCapture `formSuccessRedirectUrl`, set by an admin or whoever can edit LeadCapture.
- **Controls:** None on the client. Server-side scheme validation is unknown (the field type and metadata are not provided).
- **Mechanism:** If the field accepts `javascript:` URLs, the public same-origin form page executes script after a submit.
- **Conditions:** The attacker can edit LeadCapture records, which are normally admin-only, so exposure is low. Open redirect is out of scope.
- **Verification:** Set `formSuccessRedirectUrl` to `javascript:alert(document.domain)` and submit the form.
- **Remediation:** Allow only `http(s)` schemes, on the server and in the client before assigning.
- **Classification:** SUSPICIOUS, confidence low.

## F15. `Content-Disposition` filename handling (header parameter injection)

- **Type:** other injection (HTTP header parameter)
- **Files:**
  - `EntryPoints/Image.php`, lines 162-173 (`sanitizeFileName` only replaces `"` with `\"`, lines 497-500).
  - `EntryPoints/Pdf.php`, lines 75-83 (`Util::sanitizeFileName` is not provided).
- **Source:** the attachment name, or the template-derived PDF filename, which can include entity data.
- **Controls:** Header APIs normally reject CR/LF. Image responses carry `CSP: default-src 'none'; script-src 'none'; sandbox`. SVG is served as an attachment for document and iframe fetches.
- **Mechanism:** A name ending in `\` or containing `\"` followed by `;` can end the quoted string early and inject an extra parameter (for example `filename*=`). The impact is a changed download name. Content-Type is not controlled by the filename.
- **Conditions:** The attacker controls the attachment name or the rendered PDF filename.
- **Verification:** Upload an attachment named `a\";filename*=UTF-8''x.html` and inspect the header.
- **Remediation:** Escape backslashes as well, or emit RFC 5987 `filename*` with `rawurlencode`.
- **Classification:** LIKELY FALSE POSITIVE for XSS, confidence medium. Low-severity header parameter injection.

---

## Summary table

| ID | Type | Location | Classification | Confidence |
|---|---|---|---|---|
| F1 | DOM XSS, `innerHTML` on detached div | wysiwyg.ts 822-824, 216-232 | SUSPICIOUS | medium |
| F2 | Iframe sandbox ineffective; DOMPurify sole control; `#comment` allowed | wysiwyg.ts 407-415, 467-471; view-helper.js 885-892 | SUSPICIOUS | low |
| F3 | Style filter bypass, UI redress; limited `FORBID_ATTR` | view-helper.js 162-183, 44-47 | SUSPICIOUS | medium (bypass), low impact |
| F4 | Unescaped `SafeString` helpers (`var`, `img`, `link`) | view-helper.js 351-381, 448-587 | SUSPICIOUS | low |
| F5 | Mention regex, markdown and mXSS round trip | post.js 70-109 | LIKELY FALSE POSITIVE (script); SUSPICIOUS residual | medium / low |
| F6 | TCPDF tag filter bypass; raw HTML via `{{{ }}}` and `nl2br` | Htmlizer.php 826, 127-142 | SUSPICIOUS | medium |
| F7 | Attribute injection in `file`, `imageTag`, `checkboxTag` | Htmlizer.php 348, 378-395, 555-581 | SUSPICIOUS | low |
| F8 | Template expression handling, compiler dependency | Htmlizer.php 706-819, 113 | SUSPICIOUS | low |
| F9 | SQL expression grammar, relies on `forbidComplexExpressions` and allow-list | ItemGeneralConverter 173-175; Checker 121-148; BaseQueryComposer 1148-1304 | SUSPICIOUS | low |
| F10 | Raw `{value}` substitution in custom where | BaseQueryComposer 2888-2911 | SUSPICIOUS | low |
| F11 | `LIST:` order double-parse | BaseQueryComposer 2182-2193; Util 197-264 | LIKELY FALSE POSITIVE | medium |
| F12 | `select` and `maxTextAttributeLength` validation | SearchParams 376-386, 426-428 | LIKELY FALSE POSITIVE (SQLi); missing info | medium |
| F13 | Entry-point data into ActionRenderer pages | Unsubscribe 61-107; EventConfirmation 167-177; CampaignUrl 194-204 | SUSPICIOUS (missing info) | low |
| F14 | `location.href` from `redirectUrl` | form.js 228-230 | SUSPICIOUS | low |
| F15 | `Content-Disposition` parameter injection | Image.php 162-173, 497-500; Pdf.php 75-83 | LIKELY FALSE POSITIVE | medium |

---

## Areas examined and judged safe

- **Where-value binding:** all right-hand values (`equals`, `like`, `in`, `between`, `startsWith`, the date types and so on) end in `$this->quote()` (`BaseQueryComposer.php` 2650, 2692) or are int-cast (`intval` in the `*XDays` types). Array values become quoted `IN` lists. Nested arrays cause a TypeError, not an injection.
- **Identifiers:** column and attribute names pass through `sanitize()` (`[^A-Za-z0-9_]` stripped), `toDb` and `quoteColumn` (lines 1245-1303, 2423, 2737, 1396). Alias sanitizers remove backticks (lines 2964-2987).
- **Sub-queries built by `ItemGeneralConverter`:** link names are validated via `hasRelation` or `getRelation`, aliases are derived from real relation names plus a random suffix, and `ArrayValue` attributes and entity types go in as bound values (lines 1465-1683, 482-636).
- **Where `type` dispatch:** unknown types throw `BadRequest`. The `#` check at `Checker.php` line 124 closes the `getAllAttributesFromComplexExpression` `#` skip.
- **Checker/composer parity:** the Checker splits arguments with the same `parseArgumentListFromFunctionContent` the composer uses, and is stricter on string-with-colon cases (it rejects, never accepts, a differing parse).
- **String literals in expressions:** `getFunctionArgumentPart` takes the whole quoted argument, unescapes `\'` and passes it through `pdo->quote`, so stray inner quotes cannot split it.
- **Order by:** `SearchParams::fromRaw` restricts `order` to `ASC` or `DESC`. `Order\Applier` rejects `.` and `:` in `orderBy` and requires an existing attribute or a metadata-defined link field. The composer re-validates the direction.
- **`Item::fromRaw` parameter allow-list:** unknown keys throw. Time zones are validated through `DateTimeZone`.
- **`CaptureService`:** all queries use bound arrays (`where(['apiKey'=>…])`, `['name'=>$id]`, `['OR'=>$groupOr]` with fixed keys). Input is cut down to the configured field attributes (`filterData`, lines 806-823), and `emailAddressData` and similar keys are unset. `DateTime::modify` uses an admin-set int.
- **`CampaignUrl` Location redirect:** PHP `header()` rejects CR/LF. Redirect destinations are admin-configured. Open redirect is out of scope.
- **`Image.php` content:** it serves only types in `app.image.allowedFileTypeList`, with CSP `sandbox; script-src 'none'`, and resizes via GD only. The resize path is `basename()`-protected and `$size` is checked against a metadata array.
- **`Pdf.php` and `EventConfirmation.php` queries:** no SQL string construction. They use ORM calls and an allow-listed `action`.
- **`transformMarkdownText`:** marked's tag and html tokenizers escape raw HTML, then DOMPurify runs, then post-processing regexes run on serialized output (quotes are `&quot;`-encoded, so the `[^"]*` capture cannot break out of the attribute).
- **Other client helpers:** `options`, `breaklines` and `translate` escape properly. `complexText` returns sanitized markdown. `opt-in-confirmation-success.tpl` uses `{{defaultMessage}}` (escaped) and `{{{messageField}}}` (a child view, not raw data).
- **Htmlizer `barcodeImage`:** it is `urlencode(json_encode(...))`. `var` and `numberFormat` only read values. `postProcessHtml` restricts ids to `[A-Za-z0-9\-]`.
- **`LeadCaptureForm` and lead-capture controllers:** they pass metadata-defined view names and static layouts. `metadata.get(...)`-driven view names are not user-controlled.