# Phase 6 – Comparison and Evaluation

**Target:** EspoCRM 10.1.4, commit `87b51c760301e9d4325236fb4742866ffb1baf56` — the same locked version across the LLM, SAST and DAST passes and the verification.

## 8.1 Consolidated findings matrix

One row per unique underlying issue (duplicates merged across tools). "Yes" = the approach reported the issue as a candidate.

| Finding | Vulnerability type | LLM | SAST | DAST | Final classification |
|---|---|:--:|:--:|:--:|---|
| F1 | SQL Injection (`where.attribute`) | Yes | No | No | False positive |
| F2 | SQL Injection (`orderBy`) | Yes | No | No | False positive |
| F3 | SQL Injection (`textFilter`) | Yes | No | No | False positive |
| F4 | Stored XSS (Stream Note Markdown) | Yes | No | No | False positive |
| F5 | Stored XSS (WYSIWYG/KB/Email HTML) | Yes | Yes | Yes | False positive (script); CSS redress Unconfirmed/low |
| F6 | DOM XSS (`htmlToPlain`) | Yes | Yes | No | False positive |
| F7 | Stored XSS (Lead Capture, unauth) | Yes | No | No | False positive / Unconfirmed |
| F8 | Reflected XSS (entry-point pages) | Yes | No | No | False positive |
| F9 | OS Command Injection (`Pusher.php`) | No | Yes | No | False positive |
| F10 | XSS (Handlebars `SafeString` helpers) | Yes | Yes | No | False positive |
| F11 | DOM XSS (lead-capture `redirectUrl`) | Yes | Yes | No | False positive |

Only **F5** was reported by all three approaches; **F6, F10 and F11** by LLM+SAST; everything else by a single approach.

## 8.2 Required discussion (the eleven questions from §8.2)

**1. Which approach identified the largest number of confirmed vulnerabilities?**
None did — there were **zero confirmed** exploitable injection/XSS vulnerabilities in the investigated components. Measured instead by *useful, correctly-located candidates that advanced the investigation*, the **LLM** led: it raised 10 of the 11 unique issues and was the only approach to produce real source-to-sink reasoning across the PHP ORM and the client layer.

**2. Which approach produced the largest number of false positives?**
In absolute count, **SAST (Semgrep)**: its registry packs produced 47 hits, all outside the web application (build scripts, CI, CLI installers), and the custom rules produced 132 sink matches, almost all benign. **DAST (ZAP)** produced one misleading High ("Persistent XSS" on a JSON response that no browser parses as HTML). The **LLM** produced fewer raw false positives and, importantly, labelled most of its own candidates as "suspicious / needs verification" rather than asserting them — but it did make factual errors (e.g. Experiment A's TCPDF claim, wrong on EspoCRM 10 which uses dompdf).

**3. Which vulnerabilities were identified only by the LLM?**
F1, F2, F3 (all SQL paths), F4 (Stream Markdown), F7 (Lead Capture), F8 (entry points) — six of nine. These are logic/data-flow issues spanning multiple files and framework layers, which pattern-based SAST cannot model and which DAST did not reach.

**4. Which vulnerabilities were identified only by SAST?**
F9 (`Pusher.php` shell command). SAST exhaustively scans files nobody opened; this file was never given to the LLM and is not HTTP-reachable, so only the pattern scan surfaced it.

**5. Which vulnerabilities were identified only by DAST?**
None unique to DAST. Its one notable alert (F5) was already found statically. DAST's real contribution was *confirmation in the running app*, not discovery.

**6. Which vulnerability categories were more difficult for the LLM to identify?**
**OS command injection** — the LLM reported "no finding" because the only relevant sink (`Pusher.php`) was outside the file set it was given (Prompt-design Tip 1: you deliberately do not dump the whole repo, which is exactly why a file can be missed). More generally, anything in a file not placed in context is invisible to the LLM, whereas SAST covers the whole tree.

**7. Did providing additional architectural context improve LLM results?**
Yes, modestly. Experiment B (with the Phase 1 architecture + source→sink flows) gave **better calibration and fewer errors**: it correctly down-graded the `where`-expression path to a likely false positive (which we then confirmed), traced Lead Capture end-to-end, and added an explicit OS-command check. Experiment A, without that context, kept more items "suspicious" and made the TCPDF factual error and a wrong line number (`post.tpl:21` vs the real `:24`). The extra context mainly improved *quality and honesty about gaps*, not raw coverage — ~12 of the candidates overlapped between A and B. It did **not** cause B to overlook anything A found (apart from the false TCPDF item).

**8. Did the LLM correctly identify source-to-sink data flows?**
Largely yes at the level of *locating* source, intermediate processing and sink with correct file/line citations (we verified the citations against the locked checkout; nearly all were accurate). Where it was weaker was the **final exploitability judgment** — it could not see the runtime CSP, the sandboxed iframe, or the server storing raw HTML, so it left the strongest candidates "suspicious". That is the correct behaviour per the brief (state what is unverified rather than invent a verdict), and it is precisely the gap Phase 5 filled.

**9. Did SAST identify suspicious code patterns that were not exploitable?**
Yes — this was its dominant output. Every one of its 47 registry findings and ~132 custom-rule hits was a pattern match with no attacker-controlled data flow (ORM plumbing, `.html(translate(...))`, build tooling, `escapeshellarg`-guarded commands). It cannot reason about the ORM's expression grammar or whether a `.html()` argument is escaped upstream.

**10. Did DAST fail to identify vulnerabilities because it did not reach the relevant functionality?**
Yes, substantially. EspoCRM is a single-page app whose functionality lives behind authenticated JSON APIs, so ZAP's crawler saw almost nothing; we had to hand-seed ~69 requests. Critically, DAST **cannot reach the DOM/DOM-sink class at all** (e.g. F6 requires a UI toggle action, not one HTTP request), and it cannot judge whether stored HTML executes once rendered — it flagged F5 on the JSON response, not the render. Coverage was exactly the seed set plus parameter mutations, nothing more.

**11. What combination of approaches would you recommend for a real software development organisation?**
A layered pipeline, each covering the others' blind spots:
- **SAST in CI** for breadth and regression-catching across the whole tree (fast, cheap, exhaustive at locating patterns), tuned with custom rules for the framework's own sinks to cut the noise.
- **LLM-assisted review** for the data-flow and logic reasoning SAST lacks — best driven with architectural context (our Experiment B) and *required* to cite file/line and to declare unverified assumptions rather than conclude. Treat its output as prioritised leads, never as verdicts.
- **DAST** against a running, authenticated, data-seeded instance to confirm reachability and catch what source analysis misses, accepting that SPA/API apps need scripted endpoint seeding, not just crawling.
- **Mandatory manual verification in the running app** (Phase 5) as the gate before any finding is called real — it is the only step that saw the CSP, the iframe sandbox and the actual browser behaviour that turned every candidate here into a well-reasoned false positive.

**Bottom line:** no single tool was sufficient or trustworthy alone. The LLM found the most and reasoned the best about code, SAST was the most exhaustive locator and the noisiest, DAST confirmed runtime behaviour but reached the least, and only human verification produced defensible verdicts.
