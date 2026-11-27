# AI Security — HW1: LLM-Assisted Detection and Verification of Injection and XSS Vulnerabilities

**Course:** Information Security in the AI Era (RUNI MSc CS)
**Team:** Amit Bar Cohen, Ori Zilber, Yarin Shitrit
**Target application:** [EspoCRM](https://github.com/espocrm/espocrm) **10.1.4**, commit `87b51c760301e9d4325236fb4742866ffb1baf56` (tag `10.1.4`) — a single locked version used across all phases.

## Executive summary

| Item | Value |
|---|---|
| Application / version | EspoCRM 10.1.4 (commit `87b51c7…`) |
| Main technologies | PHP 8.4, custom framework + custom ORM (PDO), MySQL 8, Apache 2.4; Backbone/jQuery/Handlebars SPA with marked, DOMPurify, Summernote |
| LLM used | Claude Sonnet 5.5 (`claude-sonnet-5-5`) via Claude Code sub-agents — two experiments (limited vs. extended context) |
| SAST tool | Semgrep Community Edition 1.186.0 (registry packs + 6 custom rules) |
| DAST tools | OWASP ZAP 2.17.0 (automation framework), manual browser testing |
| Findings reported (candidates) | LLM ~15/experiment; SAST 47 registry + 132 custom sink matches; DAST 2 relevant alerts → **9 unique underlying issues** |
| **Confirmed vulnerabilities** | **0** (8 well-reasoned false positives, 2 low/unconfirmed residuals) |
| Main conclusion | The selected attack surface is defended in depth (parameterised ORM + metadata whitelists + DOMPurify + sandboxed iframes + strict `no-unsafe-inline` CSP). No single tool was sufficient; only live human verification produced defensible verdicts. |

Scope was restricted to **injection and XSS only** (auth/authz/IDOR excluded). All work was done on a local Docker instance; nothing was published.

## Repository structure

```
espocrm-assignment-phases1-4/
  application-selection-proposal.md     # §2.4 proposal (app, version, components)
  phase1-reconnaissance.md              # §3 architecture, 19 inputs, 9 source→sink flows
  phase2-llm-analysis.md                # §4 LLM discovery (Experiment A vs B)
  phase3-sast-semgrep.md                # §5 Semgrep SAST
  phase4-dast-zap.md                    # §6 OWASP ZAP DAST + manual
  phase5-verification.md                # §7 independent verification (code + LIVE browser PoC)
  phase6-comparison.md                  # §8 consolidated matrix + all 11 discussion questions
  phase7-10-conclusions.md              # §9 remediation (N/A) + §10 conclusions
deploy/
  docker-compose.yml                    # reproducible EspoCRM 10.1.4 + MySQL 8 lab
phase5/evidence/                        # raw Phase 5 evidence (this work)
  sqli_probes.txt                       # live SQLi request/response logs + reason headers
  browser_poc_results.md                # CSP + DOMPurify + iframe-sandbox browser probes
  entrypoint_reflection.txt             # reflected-XSS probes on public entry points
  kb_created.json / email_created.json / note_created.json   # seeded payloads (raw-stored HTML)
  kb_article_no_script_css_overlay.jpg  # screenshot: script neutralised, CSS overlay contained
```

## Reproducing the environment

```bash
# 1. Run the locked application locally (bound to 127.0.0.1:8080)
cd deploy && docker compose -p hw1espo up -d
#    admin / admin-lab-pass  (throwaway lab credentials)

# 2. Clone the exact source for code review / SAST
git clone --branch 10.1.4 https://github.com/espocrm/espocrm.git espocrm-src
cd espocrm-src && git rev-parse HEAD   # -> 87b51c760301e9d4325236fb4742866ffb1baf56
```

`espocrm-src/` (the upstream checkout, ~10k files) is intentionally **git-ignored** here; reproduce it with the command above at the pinned commit.

## Final classification (Phase 5)

| ID | Finding | Type | Reported by | Final classification |
|---|---|---|---|---|
| F1 | `where[].attribute` → SQL | SQLi | LLM | False positive (metadata whitelist; live HTTP 400) |
| F2 | `orderBy` → ORDER BY | SQLi | LLM | False positive (field whitelist; live HTTP 400) |
| F3 | `textFilter` → LIKE/full-text | SQLi | LLM | False positive (bound params; no SLEEP delay) |
| F4 | Stream Note Markdown | Stored XSS | LLM | False positive (escaped; js-scheme stripped) |
| F5 | WYSIWYG/KB/Email HTML | Stored XSS | LLM+SAST+DAST | False positive (DOMPurify+sandbox+CSP); CSS redress Unconfirmed/low |
| F6 | `htmlToPlain` DOM sink | DOM XSS | LLM+SAST | False positive (text-only, detached, CSP) |
| F7 | Lead Capture (unauth) store | Stored XSS | LLM | False positive / Unconfirmed |
| F8 | Public entry-point pages | Reflected XSS | LLM | False positive (params are DB keys) |
| F9 | `Pusher.php` shell command | OS cmd inj. | SAST | False positive (`escapeshellarg`) |

## Status / notes for the team

- **Phases 1–4** are the summary reports authored earlier by the team.
- **SAST/DAST raw artifacts regenerated (2026-11-27):** the Semgrep and ZAP raw outputs the Phase 3/4 reports reference were not preserved, so they were **regenerated against the same locked instance** — see `espocrm-assignment-phases1-4/REGENERATED-SAST-DAST.md`. Semgrep registry packs reproduced the report **exactly** (47 findings); custom rules 139 vs the report's 132 (breakdown aligned); ZAP auth/public raised **no injection/XSS alert**, matching Phase 4. Files live in `phase3/` and `phase4/`.
- **Phase 2 LLM transcripts added:** the exact prompts and responses are in `espocrm-assignment-phases1-4/phase2/` (`prompt_A_limited.md`, `prompt_B_extended.md`, `response_A.md`, `response_B.md`).
- **Remaining for final submission:** compile the content of these markdown files into the single **§11-template PDF** (the required submission format); optionally regenerate `semgrep_full.sarif` via `run_semgrep.sh`.
- **Phase 5, Phase 6, Phase 7/10** and all `phase5/evidence/` material are produced in this pass against the live locked instance, with real request/response logs and browser execution, per the instructor's rule that every finding needs a full source→live-demo path (and XSS needs real in-browser execution).
- The final deliverable is a **PDF** following the §11 template; these markdown files are its section content.
