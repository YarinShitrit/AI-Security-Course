# Phase 4 – DAST with OWASP ZAP (+ manual verification)

**Target:** EspoCRM 10.1.4 running locally in Docker (`http://localhost:8080`), commit `87b51c760301e9d4325236fb4742866ffb1baf56`
**Date:** 2026-11-26
**State before testing:** database backed up to `phase4/espocrm_before_dast.sql` (`mysqldump`, taken before any scan traffic).

## 1. Tool, version, configuration
- **Tool:** OWASP ZAP **2.17.0** (Docker image `ghcr.io/zaproxy/zaproxy:stable`), run headless via the ZAP Automation Framework (`zap.sh -cmd -autorun`).
- **Why ZAP:** the assignment's recommended primary DAST tool; supports scripted automation plans, which we needed since EspoCRM's crawler-visible surface is almost nothing (it is a single-page app whose real functionality lives behind authenticated JSON API calls).
- **Two plans, because EspoCRM has two very different attack surfaces:**
  - `phase4/plan_auth.yaml` — **authenticated run.** A `replacer` job injects `Authorization: Basic <admin:admin-lab-pass>` on every request (the lab credentials from our `docker-compose.yml`). A `requestor` job seeds 56 requests: GETs against every major entity's list/search/sub-resource endpoints (with `where`, `orderBy`, `textFilter`, `select` populated so the scanner has real parameters to mutate), record-detail GETs by ID, the three PDF/image/download entry points, and 9 JSON POST/PUT creates and updates (Note, Account, Contact, Lead, Case, Email, KnowledgeBaseArticle).
  - `phase4/plan_public.yaml` — **unauthenticated run.** 13 seeds: the public Lead Capture API (`POST /api/v1/LeadCapture/:apiKey` and `/form/:id`, created via the API beforehand) and the public entry points (`unsubscribe`, `confirmOptIn`→`eventConfirmation`, `campaignUrl`, `campaignTrackOpened`, `image`, `ChangePassword`, the SPA root).
- **Active-scan policy:** default strength Medium, default threshold **Off** (nothing scans unless explicitly enabled), with these rules turned on at Medium/Medium: reflected, persistent (prime+spider) and DOM XSS (40012/40014/40016/40017/40026); SQL injection — generic, MySQL, Oracle, PostgreSQL, MsSQL (40018/40019/40020/40022/40027); OS command injection (90020); server-side code injection (90019); SSTI and blind SSTI (90035/90036); XPath injection (90021); XXE (90023); CRLF injection (40003). This keeps the scan scoped to injection/XSS, per the assignment.
- **Input vectors:** URL query parameters and JSON POST bodies (the ZAP version in this image did not support the explicit `inputVectors` block in Automation Framework YAML, so this is the engine default, which does cover both).
- **Duration:** authenticated run 25 min cap (finished in that run), public run completed quickly. Logs: `phase4/zap_auth.log`, `phase4/zap_public.log`.
- **Complete scan output:** `phase4/zap_auth.json`/`.html`, `phase4/zap_public.json`/`.html`.

## 2. Coverage caveat
ZAP's traditional spider/AJAX spider were **not** used, because EspoCRM's HTML pages carry almost no links or forms the crawler could follow (the UI is built client-side from JSON after the fact). We instead hand-seeded the endpoints identified in Phase 1/2/3. This means the scan's coverage is exactly the ~69 seed requests plus whatever the active scanner derived by mutating their parameters — it is not a full-application crawl, and anything not in that seed list was not tested by ZAP.

## 3. Alert results

### Authenticated run — 13 alert types
| Risk | Alert | Plugin | Count | Relevant to injection/XSS? |
|---|---|---|---|---|
| High | Authentication Credentials Captured | 10105 | 53 | No — HTTP Basic auth over plain HTTP; expected on an unencrypted local lab instance, out of scope |
| **High** | **Cross Site Scripting (Persistent)** | **40014** | **1** | **Yes — see §4** |
| Medium | CSP: Wildcard Directive / unsafe-eval / unsafe-inline | 10055 | 3 | Defense-in-depth, not itself injection/XSS |
| Medium | CSP Header Not Set | 10038 | 3 | Defense-in-depth |
| Low | Application Error Disclosure | 90022 | 1 | Information disclosure, out of scope |
| Low | Information Disclosure – Debug Error Messages | 10023 | 1 | Out of scope |
| Low | Private IP Disclosure | 2 | 1 | Out of scope |
| Low | Server Leaks Version Info ("Server" header) | 10036 | 5 | Out of scope |
| Low | Timestamp Disclosure – Unix | 10096 | 5 | Out of scope |
| Low | X-Content-Type-Options Header Missing | 10021 | 5 | Marginal — relevant only as a secondary mitigation against reflected content being MIME-sniffed as HTML |
| Info | Modern Web Application | 10109 | 1 | Informational |

**No SQL injection, no command injection, no SSTI, no XXE alert was raised** by any of the rules enabled, against any of the 56 seeded authenticated requests (including the `where`, `orderBy`, `textFilter`, `select` parameters tested in Phase 1/2 as the main SQL-injection candidates).

### Unauthenticated/public run — 9 alert types
| Risk | Alert | Plugin | Count | Relevant to injection/XSS? |
|---|---|---|---|---|
| Medium | CSP: Wildcard Directive / unsafe-eval / unsafe-inline | 10055 | 12 | Defense-in-depth |
| Medium | CSP Header Not Set | 10038 | 5 | Defense-in-depth |
| **Medium** | **Cross-Domain Misconfiguration (CORS)** | **10098** | **1** | **Yes — see §4** |
| Low | In Page Banner Information Leak | 10009 | 1 | Out of scope |
| Low | Information Disclosure – Debug Error Messages | 10023 | 1 | Out of scope |
| Low | Server Leaks Version Info | 10036 | 5 | Out of scope |
| Low | Timestamp Disclosure – Unix | 10096 | 5 | Out of scope |
| Low | X-Content-Type-Options Header Missing | 10021 | 2 | Marginal |

**No reflected XSS, SQLi, command injection, SSTI or XXE** was raised against the public Lead Capture API or the public entry points (`unsubscribe`, `eventConfirmation`, `campaignUrl`, `campaignTrackOpened`, `image`, `ChangePassword`) — the same pages Phase 2's LLM flagged as candidates (F13/F14 in the Phase 2 report) because their query parameters and stored text are embedded into `ActionRenderer`-served pages.

## 4. The two relevant alerts, explained and verified

### 4.1 "Cross Site Scripting (Persistent)" — `KnowledgeBaseArticle.body` (plugin 40014)
- **What ZAP did:** during the seed phase, ZAP's own active-scan payload `<img src=x onerror=alert(1);>` was submitted as the `body` of a `KnowledgeBaseArticle` created during our seeding, then ZAP's passive scanner saw that exact string echoed back unescaped in the **JSON response** of `GET /api/v1/KnowledgeBaseArticle`.
- **Important nuance ZAP does not know:** that response is `Content-Type: application/json`, not `text/html` — the browser never parses it as markup, so this specific GET cannot execute script by itself. The actual risk is only realized later, when a view renders that stored field as HTML in the DOM. This matches candidate **F5 (LLM)** / **C2 (SAST)**: the question isn't whether the server stores raw HTML (it does, confirmed), but whether the client ever outputs it unsanitized.
- **What we verified manually in the running instance** (not via ZAP — via the admin UI, after creating test KB articles through the API with the same kind of payload):
  - **KB article, `isHtml` not set (plain-text rendering):** the stored markup (`<img src=x onerror="...">`) is rendered as **escaped text** (`&lt;img ...&gt;`) — **safe**.
  - **KB article, `isHtml: true` (rendered in the field's sandboxed iframe):** the payload came through DOMPurify — `onerror`, `<svg onload>` and similar script-bearing attributes were **stripped**; the markup rendered as inert HTML. No script executed.
    - **However**, a CSS payload (`position:fixed !important` full-screen overlay plus a `<style>` tag) **did pass through** into the rendered output. This confirms the style-filter bypass flagged independently by both LLM experiments (A-F3 / B-F7) and Semgrep's custom-rule triage (Phase 3 §5, item 2): it is a UI-redress / CSS-injection issue, not script execution.
  - **Stream Note post** (same class of payload, including a `javascript:`-style Markdown link): rendered fully escaped, link stripped — safe, consistent with Phase 2's "likely false positive for script execution" conclusion on the mention/Markdown path (candidate F5/F8 in the two LLM reports).
- **Classification:** **Likely false positive as reported** (the API response itself isn't an XSS sink). **The underlying concern is confirmed but mitigated for the paths tested**: HTML is stored unsanitized server-side, but DOMPurify neutralizes script on the two render paths we checked (KB article detail, Stream note). The CSS/style bypass is a real, lower-severity finding (UI redress), already identified by the LLM/SAST passes and now confirmed live.
- **Not completed:** the single highest-priority candidate from Phase 2/3 — the `wysiwyg.ts` `htmlToPlain()` sink reached by unchecking "Is HTML" on an Email/WYSIWYG field in edit mode — was not run to completion in this session (the interactive browser step was stopped before finishing). **This remains an open, unverified item** and should be tested manually by the team before the report claims the WYSIWYG path is safe. Steps to do it: create/open an HTML-body Email containing an `<img src=x onerror=...>` payload in edit mode, toggle "Is HTML" off, and check whether the handler fires before any sanitized value overwrites the model.

### 4.2 "Cross-Domain Misconfiguration" — `POST /api/v1/LeadCapture/:apiKey` (plugin 10098)
- **What ZAP found:** the response carries `Access-Control-Allow-Origin: *`.
- **Context:** this endpoint is intentionally public and unauthenticated (a web-to-lead form meant to be called cross-origin from any marketing site embedding the form), so a permissive CORS header here is closer to expected behavior than to a defect. It becomes a real issue only if a *different*, session-authenticated endpoint shares the same permissive policy — not observed here (the authenticated run's requests did not raise this alert).
- **Classification:** **Likely by design, low severity** for this specific endpoint. Not an injection/XSS finding; noted for completeness since CORS misconfiguration is adjacent to the assignment's spirit (untrusted origins reading responses) but is explicitly out of the assignment's scope (CSRF/access-control family).

## 5. Comparison with LLM (Phase 2) and SAST (Phase 3)
| Candidate | LLM | SAST | DAST (ZAP) | DAST manual |
|---|---|---|---|---|
| `where`/`orderBy`/`textFilter` SQL expression paths | Suspicious → later ruled likely-false-positive (strict access control confirmed) | No sink reachable from source alone | **No alert** across 56 authenticated requests with populated `where`, `orderBy`, `textFilter`, `select` params | — |
| Stream Note Markdown/mention XSS | Likely false positive for script execution | N/A | Not separately alerted | **Confirmed safe** — payload rendered fully escaped |
| KnowledgeBase / WYSIWYG stored HTML → DOMPurify | Suspicious (gaps in moderate-sanitize mode) | Flagged C2 (editor/email paths) | **Flagged (persistent XSS, on the raw JSON, not the rendered page)** | **Script execution: not reproduced** (DOMPurify held). **CSS/style bypass: confirmed** |
| `wysiwyg.ts` `htmlToPlain` DOM sink | **Top candidate, both experiments** | Flagged (C2) | Not reachable by ZAP (requires a UI toggle action, not a single HTTP request) | **Not completed — open item** |
| Lead Capture public write → stored XSS | Suspicious, path incomplete | — | **No stored-XSS alert raised** against the public LeadCapture endpoints themselves | Not separately re-tested beyond the KB/Note checks above |
| Entry-point pages (Unsubscribe, EventConfirmation, CampaignUrl) | Suspicious, missing view files | — | **No alert** | Not manually tested |
| `Pusher.php` command injection | Not analyzed (file not provided) | Likely false positive (input is character-whitelisted) | Not tested (WebSocket server not exercised by HTTP-based ZAP scan) | — |

**Overall:** the three methods agree far more than they disagree. None of the three produced a confirmed, exploitable injection or XSS vulnerability. DAST's main value here was (a) independently reproducing the stored-HTML concern that both the LLM and SAST had flagged, and (b) letting us manually confirm *in the running application* that DOMPurify actually blocks script execution on two real render paths, while a CSS-only bypass does get through — something neither static method could observe directly.

## 6. Deliverables checklist (section 6.4 of the assignment)
- [x] Target URL and configuration (local Docker instance, §1)
- [x] Tool and version, scan configuration (§1)
- [x] Complete scan output (`phase4/zap_auth.json/.html`, `phase4/zap_public.json/.html`)
- [x] Relevant alerts table (§3)
- [x] Manual investigation of relevant alerts (§4)
- [x] Comparison with LLM and SAST findings (§5)
- [ ] **Open:** manual verification of the `wysiwyg.ts htmlToPlain` toggle (§4.1) — still to be done before final conclusions on that candidate
- [ ] **Open:** the Unsubscribe/EventConfirmation/CampaignUrl entry points were seeded to ZAP but not separately hand-verified in the browser

## 7. Post-test cleanup
The active scan and manual testing created substantial test data (ZAP's own scan created roughly 230 KnowledgeBaseArticle records, ~630 Notes, ~230 Cases, and mutated several Account/Contact/Lead records via its active-scan payloads; we additionally created marker Email/Lead/KB/Note records). The database was restored from `phase4/espocrm_before_dast.sql` (taken immediately before any scan traffic) to return the instance to the Phase 1 baseline state before continuing to other work.

---

## 6.5 DAST findings table (report-template columns)

Combines ZAP active-scan alerts relevant to injection/XSS with the manual tests performed in the running instance (Section 4 and the Phase 5 live probes).

| ID | Vulnerability type | URL / endpoint | Parameter | Test input | Observed result | Initial assessment |
|---|---|---|---|---|---|---|
| D1 | Stored XSS | `GET /api/v1/KnowledgeBaseArticle` | `body` | `<img src=x onerror=alert(1)>` | Payload echoed unescaped in the **JSON** response (`Content-Type: application/json`), which a browser never parses as HTML | Likely false positive as reported (ZAP 40014) |
| D2 | SQL injection | `GET /api/v1/Account` (list) | `where[].attribute`, `orderBy`, `textFilter` | `SLEEP(2)`, `name; DROP--`, `(SELECT 1)`, `x' OR '1'='1` | HTTP 400 with reason headers ("Not existing attribute in where", "Order by non-existing field"), or 200 with 0 rows and **no delay** | False positive — metadata whitelist + bound parameters |
| D3 | Stored XSS (script) | KB article detail (isHtml) | `body` | `<img onerror>`, `<svg onload>`, `javascript:` link | No script executed; DOMPurify stripped handlers; body in `<iframe sandbox="">`; CSP blocks inline | False positive (live) |
| D4 | CSS / UI redress | KB article detail (isHtml) | `body` | `position:fixed !important` overlay + `<style>` | Overlay rendered but **confined to the sandboxed iframe box** | Unconfirmed / low |
| D5 | Stored XSS | Stream Note | `post` | `<img onerror>`, `[l](javascript:alert(1))`, `<script>` | Rendered fully escaped; `javascript:` link stripped; markdown preserved | False positive (live) |
| D6 | Reflected XSS | `?entryPoint=unsubscribe/confirmOptIn/eventConfirmation/campaignUrl/campaignTrackOpened` | `id`,`hash`,`emailAddress`,`uid`,`action`,`queueItemId` | `xpoc"><img src=x onerror=alert(1)>` | HTTP 400/404, minimal body, **payload not reflected**; params are DB-lookup keys | False positive |
| D7 | CORS (adjacent, out of scope) | `POST /api/v1/LeadCapture/:apiKey` | — | ZAP passive | `Access-Control-Allow-Origin: *` | By design for a public web-to-lead endpoint; out of scope |

**Distinction (required by §10).** D1 is a **tool-generated** alert; D2–D6 are **independent, manual verifications in the running application**. ZAP's spiders were not used (SPA/JSON-API app); coverage is the hand-seeded ~69 requests plus active-scan parameter mutation.
