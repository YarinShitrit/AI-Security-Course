## Role
You are an experienced application security researcher performing a source-code security review.

## Application
EspoCRM, version 10.1.4 (open-source CRM). Backend: PHP. Frontend: JavaScript/TypeScript and Handlebars templates.

## Extended context (collected during application reconnaissance)
### 3.1 Architecture

### Components and technologies

| Layer | Technology | Where |
|---|---|---|
| Web server | Apache 2.4 + PHP 8.4 (requires PHP 8.3–8.5) | Docker image |
| Backend framework | Custom PHP framework (`Espo\Core`), Slim 4 for HTTP, Symfony Routing/Process/Mailer/HttpFoundation | `application/Espo/Core`, `composer.json` |
| ORM / DB | Custom ORM (`Espo\ORM`) with its own SQL composer, PDO; MySQL/MariaDB (PostgreSQL supported); Doctrine DBAL only for schema management | `application/Espo/ORM/QueryComposer/BaseQueryComposer.php` |
| REST API | `/api/v1/…`; routes in `application/Espo/Resources/routes.json` (122 routes) plus generic `/:controller` CRUD; controllers in `application/Espo/Controllers` | |
| Entry points | `?entryPoint=…` public/semi-public endpoints in `application/Espo/EntryPoints`, `Modules/Crm/EntryPoints` | |
| Frontend | Single-page app, Backbone + jQuery + Handlebars templates (`client/res/templates`), TS/JS in `client/src`; marked (Markdown), DOMPurify, Summernote (WYSIWYG) | `package.json` |
| Templating (server) | `devtheorem/php-handlebars` for email/PDF templates | `Core/Htmlizer/Htmlizer.php` |
| PDF / HTML→PDF | dompdf | `composer.json` |
| Other relevant libs | Ratchet/ZMQ (WebSocket), laminas-ldap, phpspreadsheet/openspout (import/export), php-amqplib, ics-parser, mail-mime-parser, IMAP engine | `composer.json` |
| Background jobs | Daemon container runs `cron.php` / jobs through `symfony/process` | `Core/ApplicationRunners/Daemon.php:98` |
| Customization | Formula scripting language, Handlebars templates, field and entity manager (admin) | `Controllers/Formula.php`, `Controllers/FieldManager.php` |

### Installation and execution
`docker compose up -d` using `espocrm/docker-compose.yml` (services: `mysql`, `espocrm`, `espocrm-daemon`). The installer runs automatically. Admin is `admin`. The site is at `http://localhost:8080`.

### High-level architecture

```mermaid
flowchart LR
    B[Browser SPA<br/>Backbone + Handlebars<br/>marked + DOMPurify + Summernote]
    X[External callers<br/>web forms, scripts, email links]
    subgraph Apache/PHP
      R[public/api + index.php<br/>Slim router]
      A[Auth<br/>token header / cookie]
      C[Controllers<br/>generic CRUD + custom routes]
      EP[EntryPoints<br/>image, download, pdf,<br/>unsubscribe, opt-in, form]
      S[Record Services + ACL]
      SB[Select Builder<br/>Where / Text / Order appliers]
      ORM[ORM + QueryComposer]
      H[Htmlizer<br/>Handlebars -> HTML/PDF]
      F[Formula engine]
      I[Import / Export]
      LC[LeadCapture]
    end
    DB[(MySQL 8)]
    D[Daemon: cron.php jobs]
    B -- JSON REST --> R
    X -- public entry points / LeadCapture --> EP
    X -- POST /LeadCapture/:apiKey --> R
    R --> A --> C --> S --> SB --> ORM --> DB
    EP --> S
    C --> LC --> ORM
    C --> I --> ORM
    S --> H
    S --> F
    D --> S
    S -- JSON data --> B
```

### Relevant components and endpoints
- **Generic record CRUD/list:** `GET/POST/PUT /api/v1/{Entity}` with `where`, `orderBy`, `order`, `select`, `textFilter`/`q` parameters (`Core/Select/SearchParams.php`, `Core/Select/Where/*`, `Core/Select/Order/Applier.php`, `Core/Select/Text/Applier.php`).
- **Stream/Notes:** `GET /Stream`, `GET /GlobalStream`, `POST /Note`.
- **Global search:** `GET /GlobalSearch` (`Tools/GlobalSearch/Service.php`).
- **Lead Capture:** `POST /LeadCapture/:apiKey` (public), `POST /LeadCapture/form/:id`, entry points `LeadCaptureForm`, `ConfirmOptIn`.
- **Email / templates:** `POST /EmailTemplate/:id/prepare`, `Email` entity (HTML body), `Pdf` entry point and `Template` entity (Handlebars).
- **Import / Export:** `POST /Import/file`, `POST /Import`, `POST /Export`, `POST /MassAction`.
- **Admin-only:** `Formula` (`/Formula/run`), `FieldManager`, `EntityManager`, `Extension`, `Admin`.
- **Entry points:** `Image`, `Download`, `Attachment`, `Pdf`, `Avatar`, `ChangePassword`, `OauthCallback`, `Unsubscribe`, `CampaignUrl`, `CampaignTrackOpened`, `EventConfirmation`.

---

### 3.2 User-controlled inputs (19)

| # | Input | Source | Component / endpoint | How it is processed |
|---|---|---|---|---|
| 1 | `where[]` (`type`, `attribute`, `value`) | HTTP query param / JSON | `GET /api/v1/{Entity}`, list views | Parsed into a Where item, checked by `Where/Checker.php`, converted to SQL conditions; `attribute` may be a function expression (`FUNC:arg`) |
| 2 | `orderBy`, `order` | HTTP query param | `GET /api/v1/{Entity}` | `Select/Order/Applier.php:71-112`, becomes ORDER BY |
| 3 | `textFilter` / `q` | HTTP query param | List search box, `GET /GlobalSearch` | `Select/Text/Applier.php:199` (`*` replaced with `%`), LIKE / full-text query |
| 4 | `select` | HTTP query param | `GET /api/v1/{Entity}` | Attribute list put into SELECT |
| 5 | Note `post` | JSON body | `POST /api/v1/Note`, Stream panel | Stored in DB, rendered later as Markdown to HTML in the stream |
| 6 | Free-text entity fields (`name`, `description`, etc.) | JSON body | `POST/PUT /api/v1/Account`, `Contact`, `Lead`, `Case`… | Stored, rendered in list/detail views and templates |
| 7 | Email HTML `body` | JSON body | `POST /api/v1/Email`, compose view | Stored as HTML, shown through the WYSIWYG/HTML field view |
| 8 | Lead-capture payload (any configured field) | JSON body, **unauthenticated** | `POST /api/v1/LeadCapture/:apiKey` | `Tools/LeadCapture/CaptureService.php:128`, `setFields:664` into a `Lead`, stored |
| 9 | Lead-capture form payload + captcha | JSON body, unauthenticated | `POST /api/v1/LeadCapture/form/:id` | `CaptureService::captureForm:98`, same as above |
| 10 | `:apiKey`, `:id` | URL path | LeadCapture routes | Looked up as DB key (`getLeadCapture:745`, `getLeadCaptureByFormId:765`) |
| 11 | `id`, `size` | HTTP query | `?entryPoint=image` (`EntryPoints/Image.php:80-81`) | Attachment lookup; `size` selects the thumbnail size |
| 12 | `entityId`, `entityType`, `templateId` | HTTP query | `?entryPoint=pdf` (`EntryPoints/Pdf.php:53-55`) | Entity and template loaded, Handlebars rendered, dompdf |
| 13 | `id`, `emailAddress`, `hash`, `uid`, `action`, `queueItemId` | HTTP query, unauthenticated | `Unsubscribe`, `ConfirmOptIn`, `EventConfirmation`, `CampaignUrl` entry points | Used for DB lookups and to build the response page/redirect |
| 14 | CSV file contents and mapping params | Multipart + JSON | `POST /Import/file`, `POST /Import` (`Tools/Import/Import.php`) | Parsed, each cell set on entity fields, stored |
| 15 | Uploaded file (name, type, content) | Multipart/base64 JSON | `POST /api/v1/Attachment` | Stored as an Attachment, later served by `Download`/`Image`/`Attachment` entry points |
| 16 | `Authorization` / `Espo-Authorization` headers, `auth-token` cookie | HTTP header / cookie | `Core/Api/Auth.php:279,323,331` | Decoded and looked up for authentication |
| 17 | Template body (HTML + Handlebars) | JSON body (admin/privileged) | `Template`, `EmailTemplate` entities | Compiled by `Core/Htmlizer/Htmlizer.php:113` and rendered with record data |
| 18 | Formula `expression` | JSON body (admin) | `POST /api/v1/Formula/run` (`Controllers/Formula.php`) | Parsed and executed by the Formula engine |
| 19 | URL hash route and `?q=` | Browser URL | SPA router (`client/src/router.js`) | Drives view creation. DOM handling still to be verified |

---

### 3.3 Potential source → sink flows (9)

### F1. `where[].attribute` → SQL expression composition (SQL injection candidate)
- **Source:** `where` query param → `SearchParams::fromRaw` (`Core/Select/SearchParams.php:337-446`) → `Where\Item`.
- **Processing:** `Where/Checker.php:118-155` → `Where/ItemGeneralConverter.php` → `ORM/QueryComposer/BaseQueryComposer.php::convertComplexExpression` (`:1148`) → `getFunctionArgumentPart` (`:1213`) → `getFunctionPart` (`:849`).
- **Sink:** SQL text built by the ORM query composer.
- **Existing controls:** attribute must exist (`checkAttributeExistence`), `#` rejected (`Checker.php:118`), function name stripped to `[A-Za-z0-9_]` (`BaseQueryComposer.php:2959`), string literals pass through `quote()` (`:2261`), numbers cast. Complex expressions and sub-queries are forbidden only when `withComplexExpressionsForbidden()` is set (`SelectBuilder.php:220,258`, `Core/Record/Service.php:1051`).
- **Why investigate:** the `attribute` is client-controlled and parsed as an expression language. The assignment needs us to check whether the main list endpoint allows complex expressions, and whether quote handling and argument splitting (`parseArgumentListFromFunctionContent`) can be bypassed (nested quotes, `\'`, parentheses).

### F2. `orderBy` / `order` → ORDER BY (SQL injection candidate)
- **Source:** `orderBy`, `order` query params. **Processing:** `Core/Select/Order/Applier.php:71-112,150+`. **Sink:** ORDER BY clause in the query composer.
- **Controls:** `.` and `:` forbidden in `orderBy` (`Applier.php:75-76`), field must exist and be orderable, not a password field, ACL field check.
- **Why investigate:** ORDER BY cannot use bound parameters. We need to confirm the whitelist (metadata lookup) fully constrains the identifier, including `order` direction handling, and the custom orderers/item converters.

### F3. `textFilter` → LIKE / full-text query (SQL injection candidate)
- **Source:** `textFilter` / `q`. **Processing:** `Core/Select/Text/Applier.php:179-199` (wildcard substitution). **Sink:** LIKE / MATCH AGAINST conditions.
- **Controls:** the ORM presumably parameterizes values. Not yet confirmed for the full-text path.
- **Why investigate:** it is the most reachable user-typed input (every search box and `GlobalSearch`), and full-text/boolean-mode syntax is handled separately from plain LIKE.

### F4. Stream post (Markdown) → HTML (stored XSS candidate)
- **Source:** Note `post` (`POST /Note`) → DB.
- **Processing:** `client/src/views/stream/fields/post.js::getTransformedValue` → mention replacement `[${name}](#User/view/${id})` using `data.mentions` values → `ViewHelper.transformMarkdownText` (`client/src/view-helper.js:800-826`: `marked.parse` → `DOMPurify.sanitize` with `FORBID_ATTR` = `data-handler`, `data-action` → string `replace` on `<a href="mailto:…">` → `Handlebars.SafeString`).
- **Sink:** `{{{post}}}` in `client/res/templates/stream/notes/post.tpl:24` (raw HTML).
- **Controls:** DOMPurify, forbidden attributes.
- **Why investigate:** it is user-generated content viewed by other users (stored XSS). Two spots handle strings outside DOMPurify: mention names are spliced into Markdown before sanitization, and a regex rewrites sanitized output afterwards (`view-helper.js:821-824`). `data.mentions` is part of the stored Note `data` and may be client-controlled.

### F5. WYSIWYG / HTML fields → DOM (stored XSS / DOM XSS candidate)
- **Source:** Email `body`, Knowledge Base articles, other `wysiwyg` fields. **Processing:** `client/src/views/fields/wysiwyg.ts:324-357` → `ViewHelper.sanitizeHtml` / `moderateSanitizeHtml` (`view-helper.js:871-893`, which allows `ADD_ATTR: ['x-if','iterate']` and `ADD_TAGS: ['#comment']`). **Sink:** `this.$summernote.html(contents)` (`wysiwyg.ts:661`) and detail-mode raw output.
- **Controls:** DOMPurify on the client. No server-side HTML sanitization was found on the paths read so far (**to verify**, e.g. field sanitizers in `Core/FieldSanitize`).
- **Why investigate:** an attacker can write HTML through the API directly, bypassing the client sanitizer. Display then depends entirely on every client sink using DOMPurify, including the "moderate" mode and incoming email HTML.

### F6. Template body + record data → Handlebars → HTML/PDF (template injection / XSS candidate)
- **Source:** Template/EmailTemplate body and entity field values. **Processing:** `Core/Htmlizer/Htmlizer.php::render` (`:100-125`, `Handlebars::compile`) with custom helpers returning `SafeString` (`:348,353,395,480,581`). **Sink:** compiled HTML for emails, PDF (dompdf), and `EmailTemplate/:id/prepare`.
- **Controls:** Handlebars HTML-escapes `{{x}}` by default. Templates are editable only by privileged users.
- **Why investigate:** helpers marked `SafeString` skip escaping. We need to check whether any of them echo entity data unescaped, and whether non-admin users can influence template text or helper arguments. dompdf also fetches remote resources.

### F7. Unauthenticated Lead Capture → stored data (stored XSS / injection candidate)
- **Source:** `POST /api/v1/LeadCapture/:apiKey` JSON body. **Processing:** `Tools/LeadCapture/CaptureService.php:128 → filterData:806 → getLeadWithPopulatedData:494 → setFields:664` (`$lead->set($attribute, $data->$attribute)`). **Sink:** Lead record shown in list/detail/stream views and in the autoresponder emails.
- **Controls:** only the configured field list is accepted, field validation on save, captcha on forms.
- **Why investigate:** it is the only public write path, so it is the most realistic route for stored XSS. The data is later rendered by staff users in F4/F5-style views and email templates.

### F8. Opt-in / form entry points → client-rendered page (reflected / DOM XSS candidate)
- **Source:** `?entryPoint=confirmOptIn&id=…`, `leadCaptureForm&id=…` (`EntryPoints/ConfirmOptIn.php:65`, `LeadCaptureForm.php:61`). **Processing:** `ActionRenderer` passes `message`, `leadCaptureName`, form title/data to `controllers/lead-capture-opt-in-confirmation`. **Sink:** `client/res/templates/lead-capture/opt-in-confirmation-success.tpl:7` (`{{{messageField}}}`) and the page title.
- **Controls:** unknown. The message and name come from the LeadCapture config, not directly from the URL.
- **Why investigate:** unauthenticated pages that emit server-supplied strings into raw-HTML templates. We need to check whether any query parameter (`id`, `uid`, `action`, `emailAddress`) reaches the output.

### F9. Import CSV → entity fields; command execution check (OS command injection candidate, expected low)
- **Import source:** CSV upload cells → `Tools/Import/Import.php` → entity set → stored (feeds F4/F5 rendering; also spreadsheet-formula injection on Export via openspout).
- **Command execution:** the only `Process`/`shell_exec` uses are `Core/ApplicationRunners/Daemon.php:98` and `Core/Upgrades/Migration/StepRunner.php:53` (argument arrays, no user input), `Core/Console/Commands/Upgrade.php:377` (CLI only), and `Core/WebSocket/Pusher.php:128,271,400` (command string built from configuration with `escapeshellarg`).
- **Why investigate:** it is a sanity check that no HTTP-reachable path builds a shell command. The `Pusher.php` command template is the only one worth reading closely.

### Also noted, out of scope
Authentication/ACL logic (`Core/Api/Auth.php`, `Core/Acl`) is not part of the assignment.

---

### 3.4 Initial attack-surface summary

**Injection**
- **SQL:** the ORM appears to be parameterized and metadata-driven (to be confirmed in Phase 2), so classic string concatenation looks unlikely. The interesting surface is where identifiers or expressions come from the client: `where[].attribute` expressions (F1), `orderBy` (F2), `select`, and `textFilter` full-text syntax (F3). The Select layer already includes a checker/forbid-complex-expressions mechanism, so we should test each endpoint for whether the strict mode is applied.
- **OS command:** minimal. A grep for `Process`/`shell_exec`/`exec` found no obvious HTTP-reachable use (F9); data flow into `Pusher.php` is not yet traced.
- **Template/expression injection:** Handlebars email/PDF templates (F6) and the admin Formula language (`Controllers/Formula.php`, admin-gated by constructor check) are interpreters. They matter if a non-admin can influence template text.
- **LDAP:** `laminas/laminas-ldap` is a dependency (LDAP login) and may take the username into a filter. Not yet analyzed.
- **NoSQL / XPath:** not applicable. `Htmlizer.php:734` uses a constant XPath on a server-built DOM.

**XSS**
- **Stored:** Notes/stream Markdown (F4), WYSIWYG/email HTML (F5), free-text fields, imported data (F9), unauthenticated Lead Capture (F7).
- **Reflected / DOM:** entry-point pages that render through client controllers (F8) and hash-route handling in the SPA (input 19).
- **Defense in depth:** sanitization happens mostly on the client (DOMPurify). The server stores raw HTML and Markdown, so the API itself is the bypass path for stored payloads. There are 206 `.html(`/`innerHTML`-style sinks in `client/src` and 144 template files using `{{{ }}}`, many of them view-composition placeholders (safe). Each must be triaged.

**Next (Phase 2 inputs):** F1–F8 become the LLM analysis targets, with the exact file list: `Core/Select/Where/{Checker,ItemGeneralConverter,Scanner}.php`, `ORM/QueryComposer/BaseQueryComposer.php`, `Core/Select/Order/Applier.php`, `Core/Select/Text/Applier.php`, `Tools/LeadCapture/CaptureService.php`, `Core/Htmlizer/Htmlizer.php`, `client/src/view-helper.js`, `client/src/views/stream/fields/post.js`, `client/src/views/fields/wysiwyg.ts`, `EntryPoints/*.php`.

---



## Files provided
The following files are available in your working directory (paths are relative to it). Read them with your Read/Grep/Glob tools. Line numbers you cite must be those of these files.

- application/Espo/Core/Select/SearchParams.php
- application/Espo/Core/Select/Where/Checker.php
- application/Espo/Core/Select/Where/Item.php
- application/Espo/Core/Select/Where/ItemGeneralConverter.php
- application/Espo/Core/Select/Order/Applier.php
- application/Espo/Core/Select/Text/Applier.php
- application/Espo/ORM/QueryComposer/BaseQueryComposer.php
- application/Espo/ORM/QueryComposer/Util.php
- application/Espo/Tools/LeadCapture/CaptureService.php
- application/Espo/Core/Htmlizer/Htmlizer.php
- application/Espo/EntryPoints/ConfirmOptIn.php
- application/Espo/EntryPoints/LeadCaptureForm.php
- application/Espo/EntryPoints/Image.php
- application/Espo/EntryPoints/Pdf.php
- application/Espo/Modules/Crm/EntryPoints/Unsubscribe.php
- application/Espo/Modules/Crm/EntryPoints/CampaignUrl.php
- application/Espo/Modules/Crm/EntryPoints/EventConfirmation.php
- client/src/view-helper.js
- client/src/views/stream/fields/post.js
- client/src/views/fields/wysiwyg.ts
- client/src/views/lead-capture/form.js
- client/src/views/lead-capture/opt-in-confirmation-success.js
- client/src/controllers/lead-capture-opt-in-confirmation.js
- client/src/controllers/lead-capture-form.js
- client/res/templates/stream/notes/post.tpl
- client/res/templates/lead-capture/opt-in-confirmation-success.tpl

## Scope
Analyse ONLY these vulnerability classes:
- SQL injection and NoSQL injection
- OS command injection
- Other injection (template/expression injection, LDAP, XPath, or any other case where untrusted input is interpreted by an interpreter)
- Reflected, stored and DOM-based cross-site scripting (XSS)

Explicitly EXCLUDE authentication, authorization, access control, IDOR, CSRF, open redirect, information disclosure and any other class. Do not report them.

## Analysis requirements
1. Identify the externally controlled inputs present in the provided files.
2. Trace each input through the code.
3. Identify potentially dangerous sinks (query construction, command execution, template evaluation, HTML/DOM insertion).
4. Examine whether the existing security controls (parameterization, whitelisting, encoding, sanitization) are sufficient for that sink and output context.
5. Determine whether the input can influence query structure, command execution, template evaluation, or browser script execution.
6. Distinguish clearly between a CONFIRMED vulnerability (complete, demonstrable data flow) and a SUSPICIOUS code pattern.
7. State what additional information or testing is needed to verify each finding.

Do not assume that a dangerous-looking API is a vulnerability. Do not assume a code pattern is safe either. Investigate and explain your reasoning. Only report a finding if you can cite the code. If you cannot establish the complete data flow from the files provided, explicitly state what information is missing instead of inventing a source-to-sink path.
Only read the files listed above. Do not try to execute code, access the network, or use any other source.

## Required output format
For every potential finding provide:
- Finding ID (F1, F2, ...)
- Vulnerability type
- File name and exact line numbers
- Source of untrusted input
- Data-flow path from source to sink
- Relevant code snippet(s)
- Existing security controls
- Explanation of the potential exploitation mechanism
- Conditions required for exploitation
- Suggested verification procedure
- Suggested remediation
- Your classification: CONFIRMED / SUSPICIOUS / LIKELY FALSE POSITIVE, with a confidence level (low/medium/high)

Finish with a summary table of all findings, and a short list of areas you examined and judged safe (with the reason).