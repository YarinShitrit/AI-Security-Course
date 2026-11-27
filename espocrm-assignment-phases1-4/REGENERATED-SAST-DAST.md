# Regenerated SAST & DAST raw artifacts — provenance note

The raw tool outputs the Phase 3 / Phase 4 reports reference were **not preserved** in the
working copy. They were **regenerated on 2026-11-27** against the same locked target
(**EspoCRM 10.1.4**, commit `87b51c760301e9d4325236fb4742866ffb1baf56`; live Docker instance at
`127.0.0.1:8080`) using the exact tool versions named in the reports. The `phase2/` LLM
prompt/response transcripts are the team's original run artifacts and are **not** regenerated here
(they cannot be reproduced deterministically and should be added from the original sessions).

## Phase 3 — Semgrep 1.186.0  (`phase3/`)

| Artifact | Description |
|---|---|
| `run_semgrep.sh` | the exact commands (registry packs + custom rules) |
| `custom_rules.yml` | the 6 custom rules (re-implemented from the report's description) |
| `semgrep_full.json` / `.txt` | **Run 1** — registry packs, raw + readable |
| `semgrep_custom.json` / `.txt` | **Run 2** — custom rules, raw + readable |
| `custom_findings_with_code.json` | each custom finding with its matched source line attached |

**Run 1 (registry packs) — 47 findings — exact reproduction of the original report:**

| Rule | Count | Original report |
|---|--:|--:|
| `detect-child-process` (CWE-78) | 27 | 27 |
| `github-actions-mutable-action-tag` | 13 | 13 |
| `tainted-filename` | 6 | 6 |
| `npm-missing-minimum-release-age` | 1 | 1 |
| **Total** | **47** | **47** |

All 47 are in build tooling / CI config / CLI installers — **none in the web application code**,
exactly as the report states. (154 rules ran on 9,510 files.)

**Run 2 (custom rules) — 139 findings** (original report: 132; breakdown closely matches):

| Rule | Count | Original |
|---|--:|--:|
| `espo-js-html-sink-nonliteral` (DOM HTML sinks) | 73 | 73 |
| `espo-php-raw-sql-concat` | 29 | 32 |
| `espo-js-safestring-nonliteral` | 14 | 7 |
| `espo-js-location-assign-nonliteral` | 12 | 10 |
| `espo-php-handlebars-safestring-nonliteral` | 6 | 5 |
| `espo-php-shell-exec-nonliteral` | 5 | 5 |

Small deltas are because the original custom-rule YAML was not preserved and these rules were
re-derived from the report's prose; the DOM-sink and process-exec rules match exactly, and the
triage conclusions (Phase 3 §4–§5) are unchanged. `semgrep_full.sarif` can be regenerated with
`run_semgrep.sh` (omitted here to avoid a redundant second full scan).

## Phase 4 — OWASP ZAP (`ghcr.io/zaproxy/zaproxy:stable`)  (`phase4/`)

| Artifact | Description |
|---|---|
| `plan_auth.yaml` / `plan_public.yaml` | ZAP Automation Framework plans (authenticated / public) |
| `zap_auth.json` / `.html` / `.log` | authenticated run reports + log |
| `zap_public.json` / `.html` / `.log` | public run reports + log |
| `espocrm_before_dast.sql` | DB snapshot taken before any scan traffic |

Scan scoped to injection/XSS active rules only (reflected/persistent/DOM XSS, SQLi family, OS
command, SSTI, XPath, XXE, CRLF), via a `replacer` that injects HTTP Basic admin auth (auth run).

**Authenticated run — 4 alert types, none injection/XSS:**
- High: *Authentication Credentials Captured* (HTTP Basic over plain HTTP — expected on the local lab, out of scope)
- Low: Server version header, Unix timestamp disclosure, X-Content-Type-Options missing

**Public run — 8 alert types, none injection/XSS:**
- Medium: CSP header not set / CSP wildcard / `script-src unsafe-eval` / `style-src unsafe-inline`
- Low/Info: server version, timestamp, X-Content-Type-Options, sensitive info in URL

**No SQL injection, XSS, OS command, SSTI, XPath or XXE alert was raised** by either run — matching
the Phase 4 report's conclusion. Note the public run's CSP alerts flag `script-src unsafe-eval` and
`style-src unsafe-inline` but **not** `script-src unsafe-inline`, independently corroborating the
Phase 5 finding that inline event-handler payloads cannot execute.

> As in the original Phase 4, ZAP's traditional/AJAX spiders are not used (EspoCRM is a JSON-API SPA
> with almost no crawler-visible links); endpoints are hand-seeded via the `requestor` job, so
> coverage is the seed set plus active-scan parameter mutation — not a full-application crawl.

After scanning, the instance can be restored to the pre-DAST baseline with
`docker exec -i espocrm-mysql mysql -uroot -plab-root-pass espocrm < phase4/espocrm_before_dast.sql`.
