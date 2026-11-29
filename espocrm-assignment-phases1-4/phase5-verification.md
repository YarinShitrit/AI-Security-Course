# Phase 5 – Independent Verification and Technical Analysis

**Target:** EspoCRM 10.1.4, commit `87b51c760301e9d4325236fb4742866ffb1baf56` (tag `10.1.4`) — the single locked version used in Phases 1–4 and here.
**Local instance:** Docker (`espocrm/espocrm:10.1.4-apache` + MySQL 8), bound to `127.0.0.1:8080`, admin session. Compose file: `deploy/docker-compose.yml`.
**Date:** 2026-11-27.
**Raw evidence:** `phase5/evidence/` (`sqli_probes.txt`, `browser_poc_results.md`, `entrypoint_reflection.txt`, `kb_created.json`, `email_created.json`, `note_created.json`, `kb_article_no_script_css_overlay.jpg`).

> **Ground rule (per instructor, 2026-11-27):** every "suspicious point" from Phases 2–4 is treated **only as a direction for investigation**. A finding is reported as *Confirmed* only with a full path from an externally controlled source to a **live demonstration**, and for XSS only with **actual execution observed in a real browser**. A well-reasoned *False Positive* / *Unconfirmed* is graded equally — so the emphasis below is the reasoning and the evidence, not the verdict.

The three discovery passes (LLM / SAST / DAST) collectively produced the candidate set reduced below to **11 unique underlying issues** (duplicates across tools merged). Each is verified with the A–G procedure from §7.1 of the brief: (A) locate code, (B) input source, (C) data flow, (D) existing protections, (E) exploitability, (F) controlled test, (G) classification.

---

## Environmental control discovered during verification: Content-Security-Policy

Before the per-finding analysis, one runtime fact dominates every XSS verdict and is **invisible to both the LLM and SAST** (neither sees response headers). The live application serves, on every page:

```
Content-Security-Policy: script-src 'self' 'nonce-<per-request>' 'unsafe-eval'
                         https://maps.googleapis.com; form-action 'self'; frame-ancestors 'self'
```

`script-src` contains **no `'unsafe-inline'`**. We verified in the running browser (JS console, `phase5/evidence/browser_poc_results.md`) that this makes **inline event handlers never fire**, even on an element attached to the live document:

| Test (in page context) | Result |
|---|---|
| attached `<div>` with `<img src=x onerror=...>` (inline handler) | **did not fire** (CSP) |
| attached `<svg onload=...>` (inline handler) | **did not fire** (CSP) |
| attached `<img>` with a JS-added `error` listener (not inline) | fired (load attempted; CSP only blocks the *inline* handler) |
| detached `<img>` with JS-added `error` listener | fired (a detached node *does* attempt to load) |

So any payload of the `on…=` / `javascript:` / `<svg onload>` family is neutralised at the CSP layer regardless of whether DOMPurify also removes it. This is the single most important reason the XSS candidates below resolve to *False Positive*, and it is exactly the kind of control that only **live (Phase 5) testing** surfaces.

---

## F1 — SQL injection via `where[].attribute` expression (LLM A-F9/B-F1, Phase 1 flow F1)

- **A. Code:** `Core/Select/SearchParams.php` → `Core/Select/Where/Checker.php:118-155` → `ORM/QueryComposer/BaseQueryComposer.php::convertComplexExpression` (`:1148`). On the list endpoint, `Core/Record/Service.php::find` builds the query with `withStrictAccessControl()` → `SelectBuilder.php:214-222` → `withComplexExpressionsForbidden()`.
- **B. Source:** `where[i][attribute]` query/JSON parameter on `GET /api/v1/{Entity}` (authenticated).
- **C. Flow:** attribute string → Where\Item → checker → query composer; `attribute` is parsed as an expression language (`FUNC:arg`).
- **D. Protections:** attribute must exist in metadata (`checkAttributeExistence`); complex/function expressions forbidden on the list path (strict mode); string literals pass through `quote()`; function names stripped to `[A-Za-z0-9_]`.
- **E/F. Live test:** `GET /api/v1/Account?where[0][type]=equals&where[0][attribute]=SLEEP(2)&where[0][value]=1` →
  **HTTP 400**, `X-Status-Reason: Not existing attribute 'SLEEP(2)' in where.` (`sqli_probes.txt` T3). No delay, no row leak.
- **G. Classification: FALSE POSITIVE.** The metadata whitelist rejects any attribute that is not a declared field before the string ever reaches SQL. (The LLM already reached this conclusion in Experiment B and we confirmed it live.)

## F2 — SQL injection via `orderBy` / `order` (LLM A-F11/B-F3, flow F2)

- **A. Code:** `Core/Select/Order/Applier.php:71-112` (`.` and `:` forbidden at `:75-76`; field must exist and be orderable).
- **B. Source:** `orderBy`, `order` query params.
- **E/F. Live test:** `orderBy=name; DROP TABLE account--` → **HTTP 400**, `X-Status-Reason: Order by non-existing field 'name; DROP--'.`; `orderBy=(SELECT 1)` → **HTTP 400**. Control `orderBy=name&order=desc` → **HTTP 200** (`sqli_probes.txt` T1/T2 + control).
- **G. Classification: FALSE POSITIVE.** `ORDER BY` cannot be parameterised, so EspoCRM constrains it to a metadata field whitelist; the identifier never carries attacker syntax.

## F3 — SQL injection via `textFilter` / full-text search (LLM B-F4, flow F3)

- **A. Code:** `Core/Select/Text/Applier.php:179-199` (only `*`→`%` rewrite) → LIKE / `MATCH AGAINST`.
- **B. Source:** `textFilter` / `q` (every search box, `GET /GlobalSearch`).
- **E/F. Live test:** `textFilter=Globex' AND SLEEP(2)-- -` → **HTTP 200, 0 rows, no delay** (request returned in ~0.1 s; `sqli_probes.txt` T4/T5). A separate `where value = x' OR '1'='1` test returned **0 rows** (not the whole table), proving the value is bound, not concatenated.
- **G. Classification: FALSE POSITIVE.** Values are passed as bound parameters; the attacker string is treated as a literal search term.

## F4 — Stored XSS via Stream Note Markdown / mentions (LLM A-F5/B-F8, flow F4)

- **A. Code:** `client/src/views/stream/fields/post.js` → `client/src/view-helper.js::transformMarkdownText` (`marked.parse` → `DOMPurify.sanitize` → regex rewrite) → `{{{post}}}` in `client/res/templates/stream/notes/post.tpl:24`.
- **B. Source:** Note `post` body, `POST /api/v1/Note` (seeded live, id `7a10d06154f34b0db`).
- **E/F. Live test:** we invoked the **real** `transformMarkdownText` sink in the running app (`browser_poc_results.md`). Input `test <img src=x onerror="..."> [l](javascript:alert(1)) <script>...</script> **b**` produced:
  `<p>test &lt;img ... &gt; and <a>l</a> and &lt;script&gt;...&lt;/script&gt; <strong>b</strong></p>` — raw HTML **escaped**, `javascript:` link **stripped** (anchor rendered with no `href`), markdown preserved.
- **G. Classification: FALSE POSITIVE** (for script execution). Marked escapes embedded HTML and DOMPurify drops dangerous URL schemes; the post-sanitiser regex only rewrites already-safe `mailto:` anchors.

## F5 — Stored XSS via WYSIWYG / KnowledgeBase / Email HTML body (LLM A-F1/B-F6 "top candidate", SAST C2, DAST ZAP 40014, flow F5)

This is the single strongest candidate from all three passes, so it received the fullest live test.

- **A. Code:** server stores the field raw; client renders via `client/src/views/fields/wysiwyg.ts` (`sanitizeHtml` → `ViewHelper.sanitizeHtml`/DOMPurify, detail render inside a sandboxed `<iframe>`).
- **B. Source:** `body` of `POST /api/v1/KnowledgeBaseArticle` / `Email` with `isHtml:true` (authenticated; for Lead Capture the same storage is reachable unauthenticated — see F7).
- **C. Flow:** API write → DB (raw) → list/detail read → client field view → DOM.
- **D. Protections (verified in layers):** DOMPurify on render; detail body rendered in `<iframe sandbox="">`; application CSP.
- **E/F. Live test** (KB article id `9c0393fc36d1b8b0d`, body = `<img src=x onerror=...>` + `<svg onload=...>` + `javascript:` link + `<style>` + `position:fixed` overlay; screenshot `kb_article_no_script_css_overlay.jpg`):
  - Server **stored the body unsanitised** (raw `onerror=` present in the API response) — the stored-XSS *precondition is real*.
  - On render: `window.__XSS_KB` **never set**, `document.title` **unchanged** → **no script executed**. Inspecting the iframe DOM: `onerror` attribute **removed**, `<svg onload>` **removed**, `javascript:` `href` **removed** (DOMPurify), and the body sits inside `<iframe sandbox="">` (scripts disabled regardless).
  - **However**, the `<style>` tag and the inline `style="position:fixed;…"` **survived** and produced a visible red overlay — but **confined to the sandboxed iframe's own rectangle** (the Body field box), so it cannot cover the real application chrome.
- **G. Classification:**
  - **Script XSS → FALSE POSITIVE**, defended in depth three times over (DOMPurify + iframe sandbox + CSP). ZAP's "Persistent XSS (40014)" alert fired on the *raw JSON API response* (`Content-Type: application/json`, never parsed as HTML by a browser) and is itself a false positive as reported.
  - **CSS injection / UI-redress → UNCONFIRMED (low).** Inline styles pass the sanitiser, but the sandboxed-iframe containment means we could **not** demonstrate a meaningful clickjacking/redress impact on the real UI. Reported honestly as a suspicious-but-contained pattern rather than inflated to Confirmed.

## F6 — `htmlToPlain` detached-node DOM sink (LLM A/B top DOM candidate, SAST C2/C3; verified live in Phase 5)

- **A. Code:** `client/src/views/fields/wysiwyg.ts:822-824` — `const div = document.createElement('div'); div.innerHTML = html;` then reads `textContent` only. Variants: `views/email/record/compose.js:112,286`, `helpers/misc/mailto.js:148`, `views/email/fields/body.js:271` (`$('<div>').html(x).text()`).
- **B. Source:** the field's current model value when a user toggles **"Is HTML" off** in edit mode (`wysiwyg.ts:232`), or on fetch of an HTML email body. For an attacker→victim path the HTML would originate from an inbound/replied email body.
- **C. Flow:** stored/inbound HTML → `model.get(name)` → `htmlToPlain` → `innerHTML` on a **detached** `div` → `textContent` extracted.
- **D/E. Live test** (`htmltoplain_toggle_poc.md`, screenshot `htmltoplain_toggle_broken_image.jpg`): an HTML Email (id `ab5fe5019f299fa8b`) was created via the API with the body `<img src=x onerror="window.__xss_toggle=1">` stored **raw** (server confirmed — stored-XSS precondition real). The email was opened in edit mode and **"Is HTML" was toggled off in the browser**, firing the real `htmlToPlain` path. Result: `window.__xss_toggle` → **`undefined`** — the `<img>` attempted to load and failed (broken-image icon) but the inline `onerror` **did not fire**. Blocked by the application CSP (no `'unsafe-inline'`); `htmlToPlain` also reads only `textContent` from a detached node. The jQuery `$('<div>').html()` variant behaves identically.
- **G. Classification: FALSE POSITIVE**, now confirmed by **live in-browser execution** (not code-only). The sink extracts text only, the node is detached, and the one execution vector it could theoretically enable (inline event handler) is removed by the CSP. **This closes the single open item carried from Phase 4.**

## F7 — Unauthenticated Lead Capture → stored data (LLM B-F11, flow F7)

- **A. Code:** `Tools/LeadCapture/CaptureService.php:128 → filterData:806 → setFields:664`; public route `POST /api/v1/LeadCapture/:apiKey`.
- **B. Source:** unauthenticated JSON body (the only public write path).
- **C/D. Flow & protections:** only the LeadCapture's configured field list is accepted; values saved on a `Lead`; later shown to staff through the **same** list/detail/stream field views analysed in F4/F5. No separate rendering path exists.
- **E. Exploitability:** a stored payload would have to execute in a staff browser via an F4/F5 sink — all of which are shown above to neutralise script (DOMPurify + sandbox + CSP). DAST raised no stored-XSS alert against the public endpoint either.
- **G. Classification: FALSE POSITIVE for XSS / UNCONFIRMED as an independent issue.** It is a genuine untrusted-input entry point (correctly identified), but its data converges on already-defended sinks, so it adds reachability, not a new exploit.

## F8 — Reflected / DOM XSS in public entry-point pages (LLM A/B-F13, flow F8)

- **A. Code:** `EntryPoints/Unsubscribe.php`, `ConfirmOptIn.php`, `Modules/Crm/EntryPoints/EventConfirmation.php`, `CampaignUrl.php` → `ActionRenderer` → client controllers.
- **B. Source:** `id`, `hash`, `emailAddress`, `uid`, `action`, `queueItemId` query params (unauthenticated).
- **E/F. Live test** (`entrypoint_reflection.txt`): URL-encoded payload `xpoc"><img src=x onerror=alert(1)>` injected into each param of each entry point. Every request returned **HTTP 400/404** with a minimal body (`"No item."`, `"404 Page Not Found"`) and **the payload was not reflected** in any response. The params are used only as DB-lookup keys; the page text (`messageField`) comes from server-side LeadCapture config, not the URL.
- **G. Classification: FALSE POSITIVE.** No attacker-controlled value reaches the HTML output.

## F9 — OS command injection (`Pusher.php`) (SAST C7; LLM "no finding")

- **A. Code:** `Core/WebSocket/Pusher.php:266-274` — `$command = phpPath . " command.php " . $data['accessCheckCommand']`; placeholders replaced with `escapeshellarg($value)` (`:271`).
- **B. Source:** WebSocket topic params (`authToken`, `userId`); `accessCheckCommand` itself is **server-side metadata**, not user input.
- **D/E. Protections:** every interpolated value is `escapeshellarg`-quoted; the command template is not attacker-controlled; the WebSocket daemon is a separate optional service (not exercised over HTTP, and not enabled by default in our Docker setup). Phase 1's grep found no other HTTP-reachable shell sink.
- **G. Classification: FALSE POSITIVE.** Shell metacharacters in any attacker-influenced value are escaped; this is the textbook "dangerous-looking sink, safe input" case.

## F10 — Unescaped Handlebars `SafeString` helpers (`var`, `img`; PHP `file`/`imageTag`/`checkboxTag`) (LLM A-F4/B-F14 + A-F7/B-F9, SAST C4/C8)

- **A. Code:** client `client/src/view-helper.js:352` (`img` → `new Handlebars.SafeString('<img src="img/${img}">')`) and `:380` (`var` → `new Handlebars.SafeString(context[name])`); server `Core/Htmlizer/Htmlizer.php:348` (`file`), `:395` (`imageTag`), `:581` (`checkboxTag`) — each returns a `SafeString` built from a non-literal, bypassing Handlebars' automatic HTML escaping.
- **B. Source:** the helper arguments. The concern is whether a *template* ever passes attacker-controlled data (a record field, a URL) into one of these helpers.
- **C. Flow:** template invocation → helper argument → `SafeString` → rendered HTML (browser DOM for the client helpers; email/PDF HTML for the PHP helpers).
- **D. Protections / actual argument values:** every `var` call site in the shipped templates is of the form `{{var <keyName> ../this}}` (verified by grep: `{{var key ../this}}`, `{{var name ../this}}`, `{{var viewKey ../this}}`, `{{var id ../this}}`, …); the helper returns `context[name]`, where `context` is the view's **internal rendering data** and the value is a framework-generated **sub-view placeholder id** (e.g. `view123`), not a user record field. No shipped template passes a record field to `{{img}}` (static icon names only; value confined to the `src="img/…"` prefix). The PHP helpers run only inside **admin-authored** Email/PDF templates; `barcodeImage` (`:480`) URL-encodes its output.
- **E. Exploitability:** to exploit, an attacker would need to control the **template source** (to write `{{var someUserField record}}` or `{{imageTag width=someField}}`), which is an admin/privileged capability. No shipped template feeds user-controlled data to any of these helpers; even the client `var` output is an internal view id, not record content. The CSP additionally blocks any inline handler such HTML might carry.
- **F. Controlled test:** static — reviewed every `{{var}}`/`{{img}}` call site in `client/res/templates` and `client/modules/*/res/templates`; none passes a record attribute. The PHP helpers require template-edit (admin) rights, outside the normal-user threat model.
- **G. Classification: FALSE POSITIVE.** The helpers are unescaped by design, but no attacker-controlled data reaches them through a shipped template; abuse requires template-authoring (admin) rights. *Optional hardening:* HTML-escape the output of `var`/`img`; restrict Email/PDF template authoring.

## F11 — `document.location.href = result.redirectUrl` in the public lead-capture form (LLM A-F14, SAST C5)

- **A. Code:** `client/src/views/lead-capture/form.js:229` — `document.location.href = result.redirectUrl;`.
- **B. Source:** `result.redirectUrl` is returned by the server (`Tools/LeadCapture/CaptureService.php:115` → `FormResult.redirectUrl` → `Api/PostForm.php:57`); its value is the LeadCapture's **`formSuccessRedirectUrl`** configuration field.
- **C. Flow:** admin-configured `formSuccessRedirectUrl` → stored on the LeadCapture entity → returned to the public form after a successful submit → assigned to `document.location.href`.
- **D. Protections:** `formSuccessRedirectUrl` is declared **field `type: url`** (`audited: true`) in `entityDefs/LeadCapture.json` (not a free-text field); the value is **admin/privileged-controlled** — the public visitor cannot influence it; and the live **CSP** (`script-src 'self' 'nonce-…'`, no `'unsafe-inline'`) blocks navigation to a `javascript:` URL.
- **E. Exploitability:** the only actor who can place a `javascript:` payload is someone who already administers the LeadCapture configuration, not an external attacker — and the `javascript:` vector is additionally CSP-blocked. The remaining effect (navigating a visitor to an arbitrary URL) is an **open redirect**, explicitly out of scope.
- **F. Controlled test:** static — traced source (admin config field, `type: url`) to sink; the live CSP (captured in `evidence/csp_header.txt`) blocks `javascript:` navigation. No normal-user path sets the value.
- **G. Classification: FALSE POSITIVE** (for XSS). The sink value is admin-controlled and the `javascript:` vector is CSP-blocked; the residual open-redirect concern is out of scope. *Optional hardening:* validate the scheme (`http`/`https` only) server-side on the `url` field and client-side before the assignment.

---

## §7.3 Evidence summary

All code citations were re-checked against the locked checkout (`espocrm-src/`, commit `87b51c7…`). Live request/response logs, browser-console probe results and a screenshot are in `phase5/evidence/`. The test instance was seeded only with throwaway records; no production system was touched; nothing is published, and any genuine issue would be reported to the EspoCRM maintainers first (none of the eleven rose to that bar).

## §7.4 Consolidated verification table

Each row carries every field the §11 template asks for per finding: reported-by, type, final classification, **security impact**, and **remediation recommendation**. The per-finding source, sink, data-flow, existing controls, verification procedure and evidence are in the F1–F9 write-ups above.

| ID | Finding | Type | Reported by | Final classification | Security impact (as verified) | Remediation recommendation |
|---|---|---|---|---|---|---|
| F1 | `where[].attribute` expression → SQL | SQLi | LLM | **False positive** (metadata whitelist, live 400) | None — attacker cannot alter SQL structure | None required; keep strict access control on all search paths |
| F2 | `orderBy`/`order` → ORDER BY | SQLi | LLM | **False positive** (field whitelist, live 400) | None — identifier is metadata-whitelisted | None required; preserve the `.`/`:` rejection + field whitelist |
| F3 | `textFilter` → LIKE/full-text | SQLi | LLM | **False positive** (bound params, no delay) | None — value is bound, treated as a literal | None required |
| F4 | Stream Note Markdown/mentions | Stored XSS | LLM | **False positive** (escaped + js-scheme stripped) | None — no script executes | None required; (hardening) escape regex input in mention handling |
| F5 | WYSIWYG/KB/Email stored HTML | Stored XSS | LLM + SAST + DAST | **False positive** (DOMPurify+sandbox+CSP); CSS redress **Unconfirmed/low** | Script: none. CSS overlay: cosmetic, confined to the sandboxed field iframe | (Hardening) `FORBID_ATTR:['style']` / strip `<style>` in the moderate profile |
| F6 | `htmlToPlain` detached innerHTML | DOM XSS | LLM + SAST | **False positive** (text-only, detached, CSP) | None — sink extracts text only; inline handlers blocked by CSP | (Hardening) parse via `DOMParser`/inert document instead of a live detached `div` |
| F7 | Unauthenticated Lead Capture store | Stored XSS | LLM | **False positive for XSS / Unconfirmed** (converges on defended sinks) | None demonstrated — data renders through F4/F5-defended sinks | (Defence in depth) server-side HTML sanitisation on write |
| F8 | Public entry-point pages | Reflected XSS | LLM | **False positive** (params are DB keys, not reflected) | None — no attacker value reaches HTML output | None required |
| F9 | `Pusher.php` shell command | OS cmd inj. | SAST | **False positive** (`escapeshellarg`, server-side template) | None — values shell-escaped; template server-controlled; WS daemon optional | None required; keep `escapeshellarg` on every interpolated value |
| F10 | Handlebars `SafeString` helpers (`var`/`img`; PHP `file`/`imageTag`/`checkboxTag`) | XSS (template) | LLM + SAST | **False positive** (no shipped template passes user data; abuse needs admin template rights) | None under the normal-user model | None required; (hardening) HTML-escape `var`/`img` output |
| F11 | Lead-capture `redirectUrl` → `location.href` | DOM XSS | LLM + SAST | **False positive** (admin-set `url` field; `javascript:` CSP-blocked) | None for XSS; residual open-redirect is out of scope | None required; (hardening) restrict scheme to `http`/`https` |

**Net result:** 0 confirmed exploitable injection/XSS vulnerabilities in the components investigated. Ten well-reasoned false positives, two low/unconfirmed residuals (CSS passthrough in sandboxed iframe; Lead Capture reachability). Per the rubric, the value of this phase is the verified source-to-sink reasoning and the live evidence for each verdict, not a vulnerability count — and the result itself is a meaningful finding: EspoCRM 10.1.4 defends this attack surface with parameterised ORM access, metadata-driven identifier whitelists, client-side DOMPurify, sandboxed iframes for rich-text, and a strict (`no unsafe-inline`) CSP acting as a backstop.
