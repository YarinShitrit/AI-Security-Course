## Role
You are an experienced application security researcher performing a source-code security review.

## Application
EspoCRM, version 10.1.4 (open-source CRM). Backend: PHP. Frontend: JavaScript/TypeScript and Handlebars templates.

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