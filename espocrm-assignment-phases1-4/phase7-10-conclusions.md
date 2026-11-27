# Phase 7 – Remediation  &  Section 10 – Conclusions and Recommendations

## Phase 7 – Remediation (not applicable)

Phase 7 is conditional on confirmed vulnerabilities. Our Phase 5 verification produced **zero confirmed exploitable injection or XSS vulnerabilities** in the investigated components; every unique candidate resolved to a well-reasoned *False positive* or a low/*Unconfirmed* residual. Per the assignment's own rubric note ("if no vulnerabilities were found the points for this section will be transferred to Comparison & Evaluation (Phase 6)"), no remediation is implemented, and the instructor's rule that **arbitrary changes must not be presented as fixes** is respected.

Two low-severity hardening *suggestions* (not vulnerabilities) that the investigation surfaced, offered for completeness only:

1. **Inline CSS in rich-text fields (F5).** DOMPurify currently permits `style` attributes and `<style>` blocks, allowing a `position:fixed` overlay inside the sandboxed field iframe. Although containment makes this cosmetic, EspoCRM could pass `FORBID_ATTR:['style']` / strip `<style>` in the "moderate" sanitiser profile if full-bleed styling is not required. This would be reported to the maintainers as a hardening note, not a vulnerability.
2. **Defence-in-depth already present.** No action needed on the SQL layer, the DOM sinks or the command sink — the existing controls (parameterised ORM, metadata whitelists, DOMPurify, iframe `sandbox`, strict CSP, `escapeshellarg`) are the correct root-cause mitigations and already in place.

Nothing has been or will be published; had any finding reached the "confirmed" bar it would have been reported privately to the EspoCRM project before any disclosure.

## Section 10 – Conclusions and Recommendations

**Which approach was most effective, and why?**
For *discovery and reasoning*, the **LLM** — it raised 8 of 9 unique candidates, cited accurate file/line source-to-sink paths across both the PHP ORM and the JS client, and (especially with architectural context in Experiment B) calibrated its own confidence and declared its gaps. For *breadth*, **SAST** exhaustively located sink patterns in files no human opened (it alone found `Pusher.php`). For *ground truth*, **manual verification in the running browser** was decisive and irreplaceable. No single approach was sufficient.

**Main limitations of LLM-based analysis.**
(1) It only sees the files placed in its context — the deliberate "don't dump the whole repo" strategy (Tip 1) caused it to miss `Pusher.php` entirely. (2) It cannot observe runtime state — it never saw the CSP header, the iframe sandbox, or that the server stores raw HTML, so it could not finish the exploitability judgment and correctly left strong candidates "suspicious". (3) It made occasional factual errors (the TCPDF claim, a wrong line number) that only code verification caught.

**What SAST and DAST contributed.**
SAST: exhaustive, cheap, regression-friendly pattern location — and a large volume of non-exploitable matches that had to be triaged. DAST: confirmation of *runtime* behaviour on the live app (it reproduced the stored-HTML concern and let us watch DOMPurify actually neutralise script), at the cost of poor reach into an SPA/JSON-API application and no access to the DOM-sink class at all.

**What types of vulnerabilities were missed (by each method).**
- LLM: a sink in a file outside its context (OS command injection candidate).
- SAST: every cross-layer logic/data-flow issue (the entire SQL-expression, Markdown, and entry-point analysis) — it reported none of them.
- DAST: the DOM-based sink class (`htmlToPlain`), stored-HTML *render* execution (it only saw the JSON), and anything not in the hand-seeded request set.

**Recommended workflow for combining LLM + SAST + DAST + manual verification.**
SAST in CI for breadth (with framework-specific custom rules to cut noise) → LLM-assisted review with architectural context for data-flow/logic leads, required to cite evidence and declare assumptions → DAST against a running, authenticated, seeded instance for reachability → **mandatory human verification in the live application as the gate** before any finding is called real. Treat tool output as prioritised leads, never verdicts.

**Overall conclusion.**
On the locked EspoCRM 10.1.4 (commit `87b51c7…`) attack surface we selected — the query/search layer, Stream/Notes, Lead Capture, templates/PDF, and WYSIWYG/email — we found **no confirmed injection or XSS vulnerability**. That is itself a substantive result: the application defends this surface with a parameterised, metadata-driven ORM, client-side DOMPurify, sandboxed rich-text iframes, and a strict `script-src` CSP with no `unsafe-inline` acting as a backstop. The exercise's real lesson is methodological — the three automated approaches disagreed as often as they agreed, each had a characteristic blind spot, and only disciplined, live, source-to-sink human verification produced defensible conclusions.
