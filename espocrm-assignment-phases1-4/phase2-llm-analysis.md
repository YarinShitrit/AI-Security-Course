# Phase 2 – LLM-Based Vulnerability Discovery

**Target:** EspoCRM 10.1.4, commit `87b51c760301e9d4325236fb4742866ffb1baf56`
**Date of use:** 2026-11-26

## 1. Model and settings
| | Experiment A (limited context) | Experiment B (extended context) |
|---|---|---|
| Model | `claude-sonnet-5-5` (Claude Sonnet 5.5), confirmed in the agent transcripts | same |
| Run as | Fresh sub-agent inside Claude Code (desktop app), no shared context with B | Fresh sub-agent, no shared context with A |
| Tools | Read, Grep, Glob on a private copy of the 26 files; no code execution, no network | same |
| Settings | Defaults (no temperature/effort override; not controllable from the sub-agent tool). Sub-agent was started with model alias `sonnet` | same |
| Input files | The same 26 files in both (`phase2/build.py`) | same |
| Extra context | Name, version, language only | Name, version, and the full Phase 1 reconnaissance (architecture, 19 inputs, 9 source→sink flows) |

An earlier attempt using headless `claude -p` runs failed with "Credit balance is too low" and produced no analysis. Those runs are not used. The prompts were not changed between that attempt and the sub-agent runs.

The 26 files cover the query layer (`Core/Select/*`, `ORM/QueryComposer/*`), Lead Capture, `Htmlizer`, the public entry points, and the client `view-helper.js`, `wysiwyg.ts`, stream post view and lead-capture views/templates.

## 2. Prompts and responses (exact files)
- Prompt A: `phase2/prompt_A_limited.md`
- Prompt B: `phase2/prompt_B_extended.md` (identical to A, plus the Phase 1 context section)
- Response A: `phase2/response_A.md` (15 findings)
- Response B: `phase2/response_B.md` (15 findings and an explicit OS-command-injection "no finding")

Both prompts follow the section 4.2 structure (role, context, scope with explicit exclusions, analysis requirements, required output format). Neither tells the model that any function is vulnerable.

## 3. Findings (merged; nothing here is confirmed)
"A" and "B" columns show each experiment's own ID and classification. **Verification** is what we checked ourselves against the source so far.

| # | Candidate | A | B | Verification so far | Our classification |
|---|---|---|---|---|---|
| 1 | `htmlToPlain` assigns stored HTML to `div.innerHTML` (`wysiwyg.ts:822-824`, callers 216-232), no DOMPurify on that path | F1 SUSP/med | F6 SUSP/med | Citation correct (lines checked). Not yet known whether the model value can still hold raw attacker HTML when a user toggles "Is HTML" off, and whether the server sanitizes on write | **Needs investigation** (strongest candidate) |
| 2 | Client sanitizer gaps: style filter only matches exact `position:fixed` (`view-helper.js:162-183`); iframe `sandbox` set on already-created iframe (`wysiwyg.ts:409`); `#comment`/`x-if`/`iterate` allowed in "moderate" mode | F2, F3 SUSP | F7 SUSP | Style-filter code confirmed as described. The bypass (`!important`) and the sandbox timing claim are untested. Impact is CSS/UI redress unless a DOMPurify bypass exists | Needs investigation (low impact) |
| 3 | Client Handlebars helpers `var`, `img`, `button` return unescaped `SafeString` | F4 SUSP/low | F14 SUSP/low | Depends on which templates pass user data to them; not examined | Needs investigation |
| 4 | Stream post mentions: names spliced into Markdown, regex built from stored keys, DOM re-parse after DOMPurify (`post.js:66-109`) | F5 LFP (script) | F8 LFP (script) | Code confirmed (`post.js:66-73, 91`; `view-helper.js:821-824`). `{{{post}}}` is at `post.tpl:24` (A cited line 21 — incorrect). No direct script path found by either model | Likely false positive for XSS; possible rendering/ReDoS bug |
| 5 | `Htmlizer` `SafeString` helpers (`file`, `imageTag`, `checkboxTag`) and `format()` without HTML escaping | F7 SUSP/low | F9 SUSP/low | Helper lines match. Requires a template that passes attacker data to them | Needs investigation |
| 6 | `<tcpdf ` tag filter in `Htmlizer.php:826` bypassable (`<tcp<tcpdf df `) | F6 SUSP/med | – | Filter line confirmed, but **EspoCRM 10 uses dompdf, not TCPDF** (`composer.json:44`; no tcpdf dependency). The filter looks like legacy code | **Likely false positive** |
| 7 | Template compile of user-authored Handlebars (`Htmlizer.php:113, 706-819`) | F8 SUSP/low | F10 SUSP/low | Both note this is author-level power; depends on `devtheorem/php-handlebars` internals and who may edit EmailTemplate | Needs investigation |
| 8 | `where[].attribute` expression to SQL | F9 SUSP/low | F1 LFP/med-high | Both left open whether the list endpoint forbids complex expressions. **We checked: `Core/Record/Service.php:871` (`find`) builds with `withStrictAccessControl()`, which calls `withComplexExpressionsForbidden()` (`SelectBuilder.php:214-222`)** | **Likely false positive** on the main list path; other callers (Stream, notifications) still to review |
| 9 | `{value}` raw substitution into custom where clauses (`BaseQueryComposer.php:2897`) | F10 SUSP/low | F2 SUSP/low | Line confirmed. Needs a metadata `whereClause` with `{value}` in an expression position (not searched yet) | Needs investigation (low) |
| 10 | `orderBy` / `LIST:` double parse | F11 LFP | F3 LFP/high | Applier rejects `.` and `:` (`Applier.php:75-76`), so `LIST:` is unreachable from user input | Likely false positive |
| 11 | `select` list / alias handling (incl. PostgreSQL `quoteIdentifier`) | F12 LFP | F5 SUSP/low | Select applier and PostgreSQL composer not provided | Needs investigation (low) |
| 12 | `textFilter` → full-text query | – | F4 LFP/med | Applier only rewrites `*`; the sink (`FullTextSearch\DataComposer`, `Text\Filter`) was not provided | Needs investigation (sink unseen) |
| 13 | Lead Capture → stored XSS via unauthenticated JSON | – | F11 SUSP/low | Only a field whitelist and validation were found (`CaptureService.php:806-823, 664-708`); rendering not examined | **Needs investigation** (best realistic attacker route) |
| 14 | Entry-point pages (Unsubscribe, EventConfirmation, CampaignUrl, opt-in, form) | F13 SUSP/low | F13 SUSP/low; F12 LFP | `ActionRenderer` and the client views were not provided. Opt-in `id` is only a DB lookup | Needs investigation (EventConfirmation `eventName` and Unsubscribe params first) |
| 15 | `document.location.href = redirectUrl` in lead-capture form (`form.js:228-230`) | F14 SUSP/low | – | Value is admin-configured; scheme validation unknown. Overlaps with "open redirect", which is out of scope | Low priority |
| 16 | `Content-Disposition` filename escaping (`Image.php:497-500`) | F15 LFP | F15 LFP | Only `"` is escaped; impact is limited to the download name | Likely false positive |
| 17 | OS command injection | (none reported) | F16 no finding | Consistent with our Phase 1 grep; `Pusher.php` and `Import.php` were not provided to the models | No finding (so far) |

**Counts.** A: 0 confirmed, 11 suspicious, 4 likely false positive. B: 0 confirmed, 9 suspicious, 6 likely false positive, 1 "no finding". Neither model confirmed any vulnerability, and per the assignment none of these count as confirmed.

## 4. Experiment A vs B
- **Same top candidate.** Both independently put the `wysiwyg.ts` `htmlToPlain` sink first, with medium confidence and the same verification steps.
- **Overlap.** About 12 of the 17 rows above were reported by both experiments, so the extra context did not open up a new area of the 26 files.
- **Different vulnerabilities?** Only at the edges. A alone reported the TCPDF filter (a false positive) and the `redirectUrl` assignment. B alone reported the `textFilter` path, the Lead Capture stored-XSS route, the PostgreSQL alias point and an explicit OS-command check.
- **False positives.** B classified more items as likely false positives (6 vs 4) and was more confident in them, notably the `where` expression path (high-ish confidence) that we then confirmed is blocked on the list endpoint. A kept it as "suspicious" and made a factual error (TCPDF) plus a wrong line number (`post.tpl:21`).
- **Extra source-to-sink paths.** B's Phase 1 flows led it to trace Lead Capture end to end (`filterData` → `setFields` → save) and to point out that EmailTemplate authors may be ordinary users.
- **Overlooked because of context?** We saw no sign of that. B did not drop anything A found except the TCPDF and `redirectUrl` items. The Phase 1 context mainly improved calibration and structure, not coverage.
- **Honesty about gaps.** Both listed the files they needed but did not have (`ActionRenderer`, `Where\Params`, `FUNCTION_LIST`, templates, `Pusher.php`, `Import.php`). B also said which line ranges of `BaseQueryComposer.php` it did not read (1-690, 2990-end).
- **Caveat.** This is one run per experiment with a nondeterministic model, so differences of a finding or two are within noise. B also cited three DOMPurify CVE IDs from memory; we have not checked them and will not use them without checking.

## 5. What to do next
1. Test the top candidates on the running instance (Phase 5 verification): #1 (`htmlToPlain`), #13 (Lead Capture → views), #14 (EventConfirmation, Unsubscribe), then #2 (style bypass).
2. Check the server side for #1: does anything sanitize HTML on write (`Core/FieldSanitize`, Email save path)?
3. Search metadata for `{value}` in `whereClause` blocks (#9) and read `FullTextSearch\DataComposer` (#12).
4. Use these results to compare against SAST (Phase 3) and DAST (Phase 4).

---

## 4.1 LLM configuration (report-template table)

| Item | Description |
|---|---|
| LLM provider | Anthropic |
| Model | Claude Sonnet 5.5 |
| Version / release | `claude-sonnet-5-5` |
| Date of analysis | 2026-11-26 |
| Relevant settings | Defaults (no temperature/effort override exposed by the sub-agent tool); run as fresh Claude Code sub-agents with Read/Grep/Glob only, no code execution, no network. Experiment A = limited context (26 files + name/version); Experiment B = same files + full Phase 1 architecture and source→sink flows. |

## 4.5 LLM findings table (report-template columns)

Consolidated from Experiment A (15 findings) and B (16). "File and line" are as cited by the model and verified against the locked checkout. Initial assessment is the model's own stage-2 label (not a confirmation).

| ID | Vulnerability type | File and line | Source | Sink | LLM explanation (summary) | Initial assessment |
|---|---|---|---|---|---|---|
| L1 | DOM XSS | `client/src/views/fields/wysiwyg.ts:822-824` | WYSIWYG field value (`model.get`), server-stored HTML | `div.innerHTML` on a detached node | Toggling "Is HTML" off runs `htmlToPlain`, assigning raw HTML to innerHTML; a detached `<img>` still loads, so `onerror` could fire | Suspicious (top candidate, both runs) |
| L2 | Stored/DOM XSS | `wysiwyg.ts:324-357,661` | Email/KB/WYSIWYG HTML body via API | `sanitizeHtml`→summernote / detail render | Server stores raw HTML; client render depends entirely on DOMPurify; "moderate" mode allows `#comment`,`x-if`,`iterate` | Suspicious |
| L3 | CSS/HTML injection | `client/src/view-helper.js:162-183` | inline `style` in markdown/HTML | rendered style attribute | Style filter matches only exact `position:fixed`; `!important`/comments bypass → UI redress (not script) | Suspicious (low impact) |
| L4 | DOM XSS | `view-helper.js:351-381` (`img`,`var`) | Handlebars helper arguments | `new Handlebars.SafeString(...)` | Helpers emit unescaped `SafeString`; unsafe only if a template passes user data | Suspicious (low) |
| L5 | Stored XSS | `view-helper.js:800-826`, `post.js:66-109`, `post.tpl:24` | Note `post` + `data.mentions` | `{{{post}}}` triple-stash | `marked`+DOMPurify escape HTML and strip `javascript:`; residual regex/mXSS concerns only | Likely false positive (script) |
| L6 | Injection/XSS (template) | `Core/Htmlizer/Htmlizer.php:348,395,581` | template text + record data | `SafeString` helper HTML / `{{{ }}}` | `file`/`imageTag`/`checkboxTag` emit unescaped HTML into PDF/email; needs attacker-controlled args | Suspicious (low) |
| L7 | Template injection | `Htmlizer.php:113,706-819` | Template/EmailTemplate body | `Handlebars::compile` | Author-level Handlebars power; risk depends on who may edit templates and on the engine | Suspicious (low) |
| L8 | SQL injection | `ORM/QueryComposer/BaseQueryComposer.php:1148` | `where[].attribute` query param | ORM SQL expression composer | Attribute parsed as an expression language; open question whether the list path forbids complex expressions | Likely false positive (B) |
| L9 | SQL injection | `Core/Select/Order/Applier.php:71-112` | `orderBy`/`order` | ORDER BY clause | `.` and `:` rejected; field must exist and be orderable | Likely false positive |
| L10 | SQL injection | `Core/Select/Text/Applier.php:179-199` | `textFilter`/`q` | LIKE / `MATCH AGAINST` | Only `*`→`%` rewrite seen; full-text sink file not provided | Needs investigation (sink unseen) |
| L11 | Stored XSS / injection | `Tools/LeadCapture/CaptureService.php:664-708` | **Unauthenticated** JSON body | Lead record, later rendered to staff | Only public write path; field whitelist + validation; rendering not examined | Suspicious (best attacker route) |
| L12 | Reflected/DOM XSS | `EntryPoints/*` (Unsubscribe, EventConfirmation, CampaignUrl, ConfirmOptIn) | query params / stored config | `ActionRenderer`-served page | Unauthenticated pages emitting server strings; client views not provided | Suspicious (missing views) |
| L13 | OS command injection | — | — | — | No HTTP-reachable shell sink in the provided files; `Pusher.php`/`Import.php` not provided | No finding |

**Distinction (required by §10).** Every row above is a **tool-generated candidate**. None is a confirmed vulnerability; the independent, human-verified verdicts are in Section 7.
