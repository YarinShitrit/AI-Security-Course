# Phase 3 – SAST with Semgrep

**Target:** EspoCRM 10.1.4, commit `87b51c760301e9d4325236fb4742866ffb1baf56` (upstream tag checkout, source only)
**Date:** 2026-11-26

## 1. Tool, version, configuration
- **Tool:** Semgrep Community Edition **1.186.0** (Docker image `semgrep/semgrep:latest`, digest `sha256:6e1b0434…c8f1`), source mounted read-only. Script: `phase3/run_semgrep.sh`.
- **Why Semgrep:** the recommended primary tool; supports PHP, JS and TS. CodeQL was not used (licensing conditions, and it is not needed for a first pass).
- **Run 1 – registry rule packs (unmodified):** `p/php`, `p/javascript`, `p/typescript`, `p/xss`, `p/sql-injection`, `p/command-injection`, `p/security-audit`, `p/owasp-top-ten`. `--metrics=off` (so `--config=auto`, which requires metrics, was not used).
- **Run 2 – supplementary custom rules written by us:** `phase3/custom_rules.yml` (6 pattern-based rules for sinks fed by non-literal values: DOM HTML sinks, Handlebars `SafeString`, location assignment, PHP process execution, PHP raw SQL execution, PHP `SafeString`).
- **Scope:** all files tracked by git in the checkout, excluding `vendor`, `node_modules`, `tests`, `client/lib` and `*.min.js`. 9,510 files scanned (3,005 PHP, 1,058 JS, 78 TS, 591 templates, 4,577 JSON). Semgrep applied 23 PHP, 81 JS and 87 TS rules in run 1.
- **Parse quality:** about 99.9% of lines parsed; 5 files with partial-parse warnings (e.g. `client/src/model.ts`, `views/record/search.ts`, `views/fields/varchar.ts`). Those files may have been scanned incompletely.
- **Complete output (unfiltered):** `phase3/semgrep_full.json|.sarif|.txt` (run 1), `phase3/semgrep_custom.json|.txt` (run 2), `phase3/custom_findings_with_code.json` (run 2 with the matched source line attached, since Semgrep redacts code in JSON when not logged in).

## 2. Results at a glance
| Run | Findings | Injection/XSS in the web application code |
|---|---|---|
| 1. Registry packs | 47 | **None.** 27 `detect-child-process`, 13 GitHub-Actions tag pinning, 6 `tainted-filename`, 1 npm setting. All in build tooling, CI config or CLI scripts |
| 2. Custom rules | 132 | 132 sink matches to triage, none confirmed. 73 DOM HTML sinks, 32 PHP raw-SQL calls, 10 location assignments, 7 JS `SafeString`, 5 PHP process calls, 5 PHP `SafeString` |

**The standard rules found nothing in the application.** This is a coverage limit, not evidence of safety: the community PHP ruleset is small (23 rules), is mostly pattern-based, and has no model of EspoCRM's ORM, its Select layer or its Handlebars helpers.

## 3. Run 1 – findings table (all 47, grouped)
| ID | Tool / rule | Type | File and line | Source | Sink | Why reported | Initial assessment |
|---|---|---|---|---|---|---|---|
| S1–S27 | `detect-child-process` (CWE-78) | OS command injection | `Gruntfile.js:425,434,443`; `js/diff.js` (24 lines, 273–960); `js/scripts/prepare-lib-original.js:79` | Build-script variables (paths, versions) | `child_process.exec/execSync` with string concatenation, e.g. ``cp.execSync(`find ${path} …`)`` | Rule flags any `child_process` call with a non-literal | **Likely false positive for the web app:** developer/build tooling at the repo root, not reachable over HTTP. Confirm it is not shipped in the release package |
| S28–S33 | `tainted-filename` (CWE-918 per rule metadata) | File/URL handling from CLI args | `extension.php:50,56,71`; `upgrade.php:56,62,79` | `$_SERVER['argv'][1]` | File functions on the path | Argument flows into file operations | **Likely false positive:** command-line installer scripts run by an administrator; they already check the file exists and has a `.zip` extension |
| S34–S46 | `github-actions-mutable-action-tag` (CWE-1357) | CI supply chain | `.github/workflows/*.yml` (13 lines) | – | `uses: action@tag` | Action pinned by mutable tag | Out of scope (not injection/XSS) |
| S47 | `npm-missing-minimum-release-age` | Supply chain | `.npmrc:1` | – | – | npm setting | Out of scope |

## 4. Run 2 – custom rules: triage
These rules were written after Phase 1 and Phase 2, so they are aimed at known sinks. They find where the pattern occurs, not whether the value is attacker-controlled. Triage was done by reading the matched line (all 132) and the surrounding code (about 20).

| ID | Rule | Count | Triage summary | Initial assessment |
|---|---|---|---|---|
| C1 | `espo-js-html-sink-nonliteral` (CWE-79) | 73 | Most are `.html(this.translate(...))`, `insertAdjacentHTML(iconHtml)`, avatar HTML built by the app, or admin screens. `user.js:204` escapes both `id` and `name` first. `import/step1.js:553` sanitizes. `lead-capture/fields/field-list.js:137` and the `admin/*` views are admin-only | Mostly likely false positives. The exceptions are in C2 |
| C2 | same rule, **HTML-to-plain pattern** | 6 | **`wysiwyg.ts:824`** (`div.innerHTML = html`, the LLM's top candidate); **`email/record/compose.js:112, 286`**, **`helpers/misc/mailto.js:148`** (`$('<div>').html(value)`), `email/fields/body.js:271` (calls `htmlToPlain` on the body), `email/fields/body.js:187` (`container.innerHTML = contents`). Each parses an HTML string into a live, detached element, which still runs event handlers such as `<img onerror>` | **Needs investigation.** Same class as LLM candidate #1. Which inputs reach it (reply/forward body, fetched body, signature) is untested. `compose.js:240` handles the user's own signature |
| C3 | same rule, `wysiwyg.ts:661` | 1 | `this.$summernote.html(contents)`, contents come through `sanitizeHtml` (checked earlier) | Likely false positive, relies on DOMPurify |
| C4 | `espo-js-safestring-nonliteral` (CWE-79) | 7 | `view-helper.js:352, 380, 528, 586, 602, 714, 826`. Line 826 is the Markdown output after DOMPurify. 352 and 380 return unescaped caller data (`img`, `var`) | **Needs investigation** (which templates feed user data to `var`/`img`). Same as LLM F4/F14 |
| C5 | `espo-js-location-assign-nonliteral` (CWE-79) | 10 | Seven are `?entryPoint=download&id=…` built from server ids or `helper.composeLink(...)`. Three take a server value directly: `app.js:968` (`redirectUrl`), `global-search.js:213` (`item.url`), **`lead-capture/form.js:229`** (`result.redirectUrl`) | `form.js:229` needs investigation (is `javascript:` accepted by the admin field?). Others likely false positives |
| C6 | `espo-php-raw-sql-concat` | 32 | ORM internals (`DefaultSqlExecutor`, `Locker`, `TransactionManager`, `SchemaManager`): SQL is composed by the ORM or is fixed DDL. Others are `QueryBuilder::query($query)` / `UnionBuilder` calls, which take already-built query objects, not strings. `Htmlizer.php:734` is an XPath with a constant attribute name. `PostgreSQLCustomDriver.php:116` interpolates the configured DB charset. `upgrades/5.8/scripts/AfterUpgrade.php` is a legacy upgrade script | Likely false positive. Nothing here takes request data. The rule cannot see the expression grammar in `BaseQueryComposer` |
| C7 | `espo-php-shell-exec-nonliteral` (CWE-78) | 5 | `Daemon.php:98`, `StepRunner.php:53`: argument arrays, no user input. `Upgrade.php:377`: CLI only. **`Pusher.php:400`**: shell string `"… command.php AuthTokenCheck $authToken $userId"` where both values come from the WebSocket query string (attacker-controlled), but are first reduced with `preg_replace('/[^a-zA-Z0-9\-]+/', '', …)` (`Pusher.php:~385-386`). `Pusher.php:128` escapes parameter values with `escapeshellarg` (`:271`) | **Likely false positive**: the whitelist removes all shell metacharacters. Residual: the WebSocket server is a separate optional service; we have not checked whether it is enabled in our Docker setup |
| C8 | `espo-php-handlebars-safestring-nonliteral` (CWE-79) | 5 | `Htmlizer.php:348` (`file`), `:395` (`imageTag`), `:480` (`barcodeImage`, URL-encoded), `:581` (`checkboxTag`), `Helper/Result.php:44`. Unescaped output; the arguments come from templates and record data | **Needs investigation** (same as LLM F7/F9); `:480` likely safe |

## 5. Most important findings, explained
1. **HTML string parsed in a live element (C2).** `$('<div>').html(x)` and `div.innerHTML = x` create DOM elements in the current document even when the div is never attached, so `<img src=x onerror=…>` executes. SAST found this in six places across three files; the LLM, which only had `wysiwyg.ts`, reported one. Whether any of them receives unsanitized, attacker-influenced HTML (for example a replied-to or forwarded email body) is the key question for verification.
2. **`Pusher.php:400` shell command with request-derived values (C7).** This is the only HTTP-reachable `Process`-with-a-string sink in the codebase. The input filter looks sufficient, so it is a good example of a true "dangerous-looking sink, safe input". The LLM never saw this file.
3. **`Handlebars.SafeString` / PHP `SafeString` (C4, C8).** Unescaped output helpers. Safe only if callers pass constants. The templates that call them have not been audited yet.

## 6. Comparison with the LLM results (Phase 2)
| Topic | LLM (A and B) | SAST (Semgrep) |
|---|---|---|
| `wysiwyg.ts` `htmlToPlain` sink | Reported by both, ranked first | Custom rule C2 flags it, **registry rules do not** |
| Same pattern in `compose.js`, `mailto.js`, `email/body.js` | Not reported (files not provided) | Found by custom rule C2 |
| Handlebars `SafeString` helpers (client and PHP) | Reported (A F4, F7; B F9, F14) | Custom rules C4, C8 point at the same lines |
| Lead-capture `redirectUrl` assignment | A only (F14) | Custom rule C5 flags `form.js:229` |
| `Pusher.php` command execution | Not analyzed (file not provided) | Found by custom rule C7; filtered input, likely safe |
| SQL layer (`where` expressions, `orderBy`, `{value}`, `select`) | Analysed in depth. Judged well defended. Open points about `forbidComplexExpressions` and metadata | **Nothing**: neither run can reason about the ORM's expression grammar. Raw-SQL calls found are ORM plumbing |
| Style-filter bypass, iframe sandbox timing, mention regex, DOMPurify `#comment`, Lead Capture storage, entry-point pages, TCPDF filter | Reported | **Not detectable** by pattern rules (logic or data-flow issues across layers) |
| False positives | A and B: some wrong calls (A's TCPDF finding) | Registry run: 47 hits, all outside the web app; custom run: mostly benign sinks |

**Takeaways.**
- The two approaches overlap on the main DOM sink and diverge elsewhere. SAST is better at exhaustively locating a pattern in files nobody opened. The LLM is better at logic flaws and at explaining why a sink is or is not exploitable.
- The standard rules were uninformative on PHP/ORM code. The custom rules were useful but cannot be called independent evidence, because we wrote them knowing where the LLM was pointing.
- Neither tool confirms a vulnerability. The union of candidates is the input to DAST and manual verification.

## 7. Deliverable checklist
- [x] Tool and version, configuration and rules (section 1; `custom_rules.yml`)
- [x] Complete scan output (`phase3/semgrep_*.json|.sarif|.txt`)
- [x] Relevant findings table (sections 3 and 4)
- [x] Explanation of the most important findings (section 5)
- [x] Comparison with LLM findings (section 6)
- [x] Follow-up triage of the C1 hits (done after the first write-up, see section 8)

## 8. Follow-up: C1 triage and the partially parsed files
**Partially parsed files.** Semgrep could not fully parse 5 files (TypeScript syntax such as `import('x').default<any>`). We grepped them by hand for the same sink patterns (`innerHTML`, `.html(`, `insertAdjacentHTML`, `SafeString`, `location =`, `document.write`, `eval`, `new Function`, `.append(`):
- `views/fields/varchar.ts`, `global.d.ts`, `model.ts` and `.idea/fileTemplates/…/JavaScript File.js` have **no sinks**.
- `views/record/search.ts` has sinks only at lines 721 (`innerHTML = ''`), 873-884 and 1080 (literal markup), and 961 (`filtersLabel.innerHTML`, built from filter labels that are each passed through `escapeString` first). Nothing new.

**C1 context triage.** We read the surrounding code for the DOM sinks that could carry data (43 left after dropping `translate(...)`, icon, avatar, `escapeString` and `sanitizeHtml` cases). Result:
- **Safe by construction (data escaped before `.html()`):** `link-multiple.ts:809` and `link-multiple-with-columns.js:221` / `contact/fields/accounts.js:126` (items come from `getDetailLinkHtml`, which builds `<a>` with `.text(name)`, with an explicit "do not use html to avoid XSS" comment); `array.ts:704` (items built with `.text(label)`); `attachment-multiple.ts:539`, `file.ts` (`getBoxPreviewHtml` uses `.text(name)`); `modals/edit.js:461` (header built with `textContent`); `record/panels/relationship.js:649` and `record/search.ts:961` (`escapeString`); `user.js:204` (escapes `id` and `name`).
- **Server- or admin-supplied, not user data:** `scheduled-job/list.js:55-56` (cron message/command), `site/master.js:143` (footer text), `admin/*`, `email-account/fields/folders.js:194`, `lead-capture/fields/field-list.js:137,181`, `public/install/js/install.js:501`, `admin/layouts/{grid,rows}.js` (generated CSS).
- **Editor and email-body paths (kept in C2):** `summernote-custom.js`, `wysiwyg.ts:661` (sanitized first), `email/fields/body.js:187`, `compose.js:112,240,286`, `mailto.js:148`, `wysiwyg.ts:824`.
- **Net effect:** no new candidates beyond C2. The client consistently escapes with `.text()`/`textContent`/`escapeString` where data is involved, so the remaining risk is concentrated in the HTML-to-plain and editor paths.

Not checked: callers that pass `this.header` to `ui/dialog.ts:425` and `list.ts:737` (`label`); these were judged from the surrounding lines only.

---

## 5.3 SAST findings table (report-template columns)

Grouped by rule (one row per finding group). "Initial assessment" is pre-verification.

| ID | Vulnerability type | File and line | Rule | Tool explanation | Initial assessment |
|---|---|---|---|---|---|
| S-R1 | OS command injection | `Gruntfile.js:425,434,443`; `js/diff.js` (×24); `js/scripts/prepare-lib-original.js:79` | `detect-child-process` (CWE-78) | Any `child_process.exec/execSync` call with a non-literal argument | Likely false positive — build/CLI tooling, not HTTP-reachable |
| S-R2 | Tainted file/URL | `extension.php:50,56,71`; `upgrade.php:56,62,79` | `tainted-filename` (CWE-918) | `$_SERVER['argv']` flows into file operations | Likely false positive — admin CLI installer scripts |
| S-R3 | (out of scope) | `.github/workflows/*` (×13); `.npmrc:1` | `github-actions-mutable-action-tag`, `npm-missing-minimum-release-age` | CI/supply-chain hygiene | Out of scope (not injection/XSS) |
| S-C1 | XSS (DOM) | 73 client sinks (various) | `espo-js-html-sink-nonliteral` (CWE-79) | `.html()`/`innerHTML`/`insertAdjacentHTML` with a non-literal | Mostly false positives — data escaped via `.text()`/`escapeString`/`translate` |
| S-C2 | XSS (DOM) | `wysiwyg.ts:824`; `email/record/compose.js:112,286`; `helpers/misc/mailto.js:148`; `email/fields/body.js:187,271` | `espo-js-html-sink-nonliteral` (HTML-to-plain subset) | Parses an HTML string into a live detached element | Needs investigation (same class as L1) |
| S-C4 | XSS | `view-helper.js:352,380,528,586,602,714,826` | `espo-js-safestring-nonliteral` (CWE-79) | Unescaped `Handlebars.SafeString` from a non-literal | Needs investigation (same as L4) |
| S-C5 | XSS / redirect | `app.js:968`; `global-search.js:213`; `lead-capture/form.js:229` | `espo-js-location-assign-nonliteral` | `location.href` from a non-literal (server value) | `form.js:229` needs investigation; rest likely FP |
| S-C6 | SQL injection | ORM internals (`DefaultSqlExecutor`, `Locker`, `SchemaManager`, `PostgreSQLCustomDriver.php:116`, `Htmlizer.php:734`) | `espo-php-raw-sql-concat` (CWE-89) | `->query()/->exec()` with a non-literal | Likely false positive — ORM-composed queries / fixed DDL; rule cannot see the ORM grammar |
| S-C7 | OS command injection | `Daemon.php:98`; `StepRunner.php:53`; `Upgrade.php:377`; `Pusher.php:400` | `espo-php-shell-exec-nonliteral` (CWE-78) | Process/exec with a non-literal | Likely false positive — arg arrays / CLI / `escapeshellarg` + char whitelist |
| S-C8 | XSS (template) | `Htmlizer.php:348,395,480,581`; `Helper/Result.php:44` | `espo-php-handlebars-safestring-nonliteral` (CWE-79) | Unescaped PHP `SafeString` | Needs investigation (same as L6); `:480` likely safe (URL-encoded) |

**Distinction (required by §10).** These are **tool-generated** pattern matches (47 registry + 132 custom). None is confirmed; verified verdicts are in Section 7. Registry rules found nothing in the application code — a coverage limit of the small community PHP ruleset, not evidence of safety.
