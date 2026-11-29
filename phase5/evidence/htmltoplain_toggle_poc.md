# F6 htmlToPlain — live in-browser PoC (closes the Phase 4/5 open item)

**Instance:** local Docker, http://localhost:8080, admin session. **Date:** 2026-11-29.

## Setup
HTML email created via API with a script-bearing payload stored RAW in the body:

    POST /api/v1/Email
    { "name":"toggle-test", "isHtml":true, "status":"Draft",
      "from":"a@example.com", "to":"b@example.com",
      "body":"<p>marker body</p><img src=x onerror=\"window.__xss_toggle=1\">" }
    -> id ab5fe5019f299fa8b   (server stored the raw onerror= — stored-XSS precondition is real)

## Test
1. Opened the email in edit mode (#Email/edit/ab5fe5019f299fa8b).
2. Unchecked the "Is HTML" toggle -> fires wysiwyg.ts htmlToPlain() on the stored body.
3. Read the execution marker in the page context.

## Result
    window.__xss_toggle  ->  undefined   (xss_flag_set: false)

- No script executed. The <img src=x> attempted to load and failed (broken-image icon),
  but the inline onerror handler did NOT fire.
- Blocked by the application CSP (script-src without 'unsafe-inline'); htmlToPlain also
  only reads textContent from a detached node.

## Verdict
F6 = FALSE POSITIVE, now confirmed by live in-browser execution (not code-only).
This closes the single open item carried from Phase 4.
