const fs = require('fs');
const path = require('path');
const { marked } = require('marked');
marked.setOptions({ gfm: true, breaks: false });

const PH = process.argv[2];            // phases dir
const OUT = process.argv[3];           // output html path
const read = f => fs.readFileSync(path.join(PH, f), 'utf8');

// drop the first H1 line of a phase file (we supply our own numbered heading)
function body(f) {
  let s = read(f).split('\n');
  while (s.length && !s[0].startsWith('# ')) s.shift();
  if (s.length) s.shift();             // remove the H1
  return s.join('\n').trim();
}

// ---- Executive summary (written fresh) ----
// NOTE: exec_summary_funnel.svg must sit next to the build output at render time,
// alongside diagram.png and screenshot.jpg.
const execMd = `
<figure><img src="exec_summary_funnel.svg" alt="Candidate funnel: 196 raw candidates to 11 unique to 0 confirmed"/><figcaption>Figure 1. Detection-to-verification funnel: three methods produced ~196 raw candidates, consolidated to 11 unique issues, all verified, 0 confirmed.</figcaption></figure>

**Application:** EspoCRM 10.1.4 (commit \`87b51c760301e9d4325236fb4742866ffb1baf56\`, tag 10.1.4) — open-source CRM.
**Main technologies:** PHP 8.4, custom framework + custom ORM (PDO), MySQL 8, Apache 2.4; Backbone/jQuery/Handlebars SPA with marked, DOMPurify, Summernote.
**LLM used:** Claude Sonnet 5.5 (\`claude-sonnet-5-5\`), two experiments — limited vs. extended context.
**SAST:** Semgrep Community Edition 1.186.0 (registry packs + 6 custom rules). **DAST:** OWASP ZAP (Automation Framework) + manual browser testing.

| Approach | Candidates reported | Confirmed vulnerabilities |
|---|---|---|
| LLM (Experiment A / B) | 15 / 16 | 0 |
| SAST (Semgrep) | 47 registry + 132 custom sink matches | 0 |
| DAST (OWASP ZAP) | 2 relevant alerts | 0 |
| **Consolidated unique issues** | **11** | **0 confirmed** |

**Scope:** injection and XSS only (authentication, authorization, IDOR, CSRF, open redirect and information disclosure are out of scope).

**Number of confirmed vulnerabilities: 0.** After full source-to-sink tracing and **live, in-browser** verification, all eleven unique candidates resolved to **well-reasoned false positives** (ten) with two low/unconfirmed residuals.

**Main conclusions.** The selected attack surface — the query/search layer, Stream/Notes, Lead Capture, templates/PDF and WYSIWYG/email — is defended in depth: a parameterised, metadata-driven ORM (identifier whitelists, bound values); client-side DOMPurify; sandboxed iframes for rich-text; and a strict \`script-src\` CSP **without \`'unsafe-inline'\`** acting as a runtime backstop. No single tool was sufficient or trustworthy alone: the LLM found and reasoned the most, SAST was the most exhaustive pattern locator (and the noisiest), DAST confirmed runtime behaviour but reached the least, and only disciplined manual verification produced defensible verdicts. All testing was performed on a local Docker instance; nothing was published.
`;

// ---- assemble sections in §11 template order ----
// split the combined Phase 7 / Section 10 file into two §11-template sections
const p710 = body('phase7-10-conclusions.md');
const splitAt = p710.indexOf('## Section 10');
const remediationMd = (splitAt >= 0 ? p710.slice(0, splitAt) : p710).trim();
const conclusionsMd = (splitAt >= 0 ? p710.slice(splitAt).replace(/^##\s*Section 10[^\n]*\n/, '') : '').trim();

const sections = [
  { n: '1',  t: 'Executive Summary', md: execMd },
  { n: '2',  t: 'Application Selection and Description', md: body('application-selection-proposal.md') },
  { n: '3',  t: 'Application Architecture and Attack Surface', md: body('phase1-reconnaissance.md') },
  { n: '4',  t: 'LLM-Based Vulnerability Discovery', md: body('phase2-llm-analysis.md') },
  { n: '5',  t: 'SAST-Based Vulnerability Discovery', md: body('phase3-sast-semgrep.md') },
  { n: '6',  t: 'DAST-Based Vulnerability Discovery', md: body('phase4-dast-zap.md') },
  { n: '7',  t: 'Independent Verification and Technical Analysis', md: body('phase5-verification.md') },
  { n: '8',  t: 'Comparison and Evaluation', md: body('phase6-comparison.md') },
  { n: '9',  t: 'Remediation', md: remediationMd },
  { n: '10', t: 'Conclusions and Recommendations', md: conclusionsMd },
  { n: '11', t: 'Appendices', md: appendices() },
];

function appendices() {
  const esc = x => x.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;');
  const tr = f => '\n<div class="tx">' + esc(read('phase2/' + f)) + '</div>\n';
  return `
This report's full source lives in the project repository
(\`github.com/YarinShitrit/AI-Security-Course\`). Raw tool outputs are stored there in
\`espocrm-assignment-phases1-4/phase3/\` (Semgrep JSON/TXT) and \`phase4/\`
(ZAP JSON/HTML/logs, pre-scan DB snapshot); live verification evidence is in
\`phase5/evidence/\`. Regeneration provenance for the SAST/DAST artifacts is documented below.

## Appendix A — Exact LLM prompt (Experiment A, limited context)

${tr('prompt_A_limited.md')}

## Appendix B — Exact LLM prompt (Experiment B, extended context)

${tr('prompt_B_extended.md')}

## Appendix C — LLM response, Experiment A

${tr('response_A.md')}

## Appendix D — LLM response, Experiment B

${tr('response_B.md')}

## Appendix E — SAST/DAST regeneration provenance

${body('REGENERATED-SAST-DAST.md')}

## Appendix F — Deployment and reproduction

\`\`\`
# Run the locked application locally (bound to 127.0.0.1:8080)
cd deploy && docker compose -p hw1espo up -d       # admin / admin-lab-pass
# Clone the exact source at the pinned commit
git clone --branch 10.1.4 https://github.com/espocrm/espocrm.git espocrm-src
cd espocrm-src && git rev-parse HEAD   # 87b51c760301e9d4325236fb4742866ffb1baf56
\`\`\`

Application release / Git commit hash: **EspoCRM 10.1.4**, \`87b51c760301e9d4325236fb4742866ffb1baf56\`.
`;
}

// render body html, with diagram + screenshot injected
let bodyHtml = '';
for (const s of sections) {
  let md = s.md;
  // inject architecture diagram into section 3 (replace the mermaid fence)
  md = md.replace(/```mermaid[\s\S]*?```/,
    '\n<figure><img src="diagram.png" alt="EspoCRM architecture"/>' +
    '<figcaption>Figure 2. EspoCRM 10.1.4 high-level architecture and request flow.</figcaption></figure>\n');
  let html = marked.parse(md);
  // inject screenshot into section 7 after the F5 heading
  if (s.n === '7') {
    html = html.replace(/(<h2[^>]*>F5[\s\S]*?<\/h2>)/i,
      '$1\n<figure><img src="screenshot.jpg" alt="KB article render"/>' +
      '<figcaption>Figure 3. Stored HTML payload in a KnowledgeBase article rendered live: no script executes ' +
      '(title unchanged, handlers stripped); only an inline-CSS overlay survives, confined to the sandboxed iframe.</figcaption></figure>');
  }
  bodyHtml += `<section class="sec"><h1>${s.n}. ${escapeHtml(s.t)}</h1>\n${html}</section>\n`;
}

function escapeHtml(x){return x.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;');}

const css = `
:root{--ink:#1a1a1a;--muted:#555;--line:#cfd4da;--head:#0b3d5c;--accent:#0b3d5c;--codebg:#f5f6f8;}
*{box-sizing:border-box;}
html{-webkit-print-color-adjust:exact;print-color-adjust:exact;}
body{font-family:"Segoe UI",Arial,Helvetica,sans-serif;color:var(--ink);font-size:10.5px;line-height:1.5;margin:0;}
.cover{height:100vh;display:flex;flex-direction:column;justify-content:center;text-align:center;page-break-after:always;padding:0 40px;}
.cover .kicker{letter-spacing:3px;text-transform:uppercase;color:var(--muted);font-size:11px;margin-bottom:10px;}
.cover h1{font-size:30px;color:var(--head);background:none;padding:0;border-radius:0;margin:6px 0 4px;line-height:1.25;}
.cover .sub{font-size:14px;color:var(--muted);margin-top:4px;}
.cover .meta{margin-top:40px;font-size:12px;line-height:1.9;}
.cover .meta b{color:var(--head);}
.cover .rule{width:70px;height:3px;background:var(--accent);margin:18px auto;}
section.sec{page-break-before:always;}
h1{font-size:19px;color:#fff;background:var(--head);padding:7px 12px;border-radius:4px;margin:0 0 14px;}
h2{font-size:15px;color:var(--head);border-bottom:2px solid var(--line);padding-bottom:3px;margin:20px 0 8px;}
h3{font-size:12.5px;color:var(--accent);margin:14px 0 5px;}
h4{font-size:11px;color:var(--ink);margin:10px 0 4px;}
p{margin:6px 0;}
a{color:var(--accent);text-decoration:none;}
table{border-collapse:collapse;width:100%;margin:10px 0;font-size:9px;}
th,td{border:1px solid var(--line);padding:4px 6px;text-align:left;vertical-align:top;}
th{background:#eaf1f6;color:var(--head);font-weight:600;}
tr:nth-child(even) td{background:#fafbfc;}
code{font-family:"Cascadia Code",Consolas,monospace;background:var(--codebg);padding:1px 4px;border-radius:3px;font-size:9px;}
pre{background:var(--codebg);border:1px solid var(--line);border-radius:4px;padding:9px 11px;overflow:visible;white-space:pre-wrap;word-break:break-word;font-size:8px;line-height:1.45;break-inside:auto;page-break-inside:auto;}
pre code{background:none;padding:0;font-size:8px;}
.tx{background:var(--codebg);border:1px solid var(--line);border-radius:4px;padding:9px 11px;white-space:pre-wrap;word-break:break-word;font-family:"Cascadia Code",Consolas,monospace;font-size:8px;line-height:1.5;overflow:visible;break-inside:auto;page-break-inside:auto;margin:8px 0;}
blockquote{border-left:3px solid var(--accent);background:#f3f7fa;margin:8px 0;padding:6px 12px;color:#333;}
ul,ol{margin:6px 0 6px 18px;padding:0;}
li{margin:2px 0;}
figure{margin:14px 0;text-align:center;page-break-inside:avoid;}
figure img{max-width:100%;border:1px solid var(--line);border-radius:4px;}
figcaption{font-size:9px;color:var(--muted);margin-top:5px;font-style:italic;}
hr{border:none;border-top:1px solid var(--line);margin:14px 0;}
h2,h3,h4{page-break-after:avoid;}
`;

const cover = `
<div class="cover">
  <div class="kicker">Information Security in the AI Era &middot; RUNI MSc CS</div>
  <h1>LLM-Assisted Detection and Verification of Injection and XSS Vulnerabilities</h1>
  <div class="rule"></div>
  <div class="sub">Home Assignment #1 &middot; Target: EspoCRM 10.1.4</div>
  <div class="meta">
    <div><b>Team:</b> Amit Bar Cohen &middot; Ori Zilber &middot; Yarin Shitrit</div>
    <div><b>Application:</b> EspoCRM 10.1.4 (commit 87b51c7…) &middot; PHP / MySQL / Backbone SPA</div>
    <div><b>LLM:</b> Claude Sonnet 5.5 &nbsp;|&nbsp; <b>SAST:</b> Semgrep 1.186.0 &nbsp;|&nbsp; <b>DAST:</b> OWASP ZAP</div>
    <div><b>Result:</b> 11 unique findings &middot; 0 confirmed &middot; 10 well-reasoned false positives</div>
    <div><b>Date:</b> 27 November 2026</div>
  </div>
</div>`;

const out = `<!doctype html><html><head><meta charset="utf-8"><title>HW1 — EspoCRM Injection/XSS</title>
<style>${css}</style></head><body>${cover}${bodyHtml}</body></html>`;
fs.writeFileSync(OUT, out);
console.log('wrote', OUT, (out.length/1024).toFixed(0)+'KB');
