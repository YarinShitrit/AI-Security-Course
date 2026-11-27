# Phase 5 — Browser PoC raw results (EspoCRM 10.1.4, local Docker, admin session)

## CSP in effect (response header on GET /)
script-src 'self' 'nonce-<per-request>' 'unsafe-eval' https://maps.googleapis.com; form-action 'self'; frame-ancestors 'self'
=> no 'unsafe-inline' in script-src => inline event handlers (onerror/onload) never execute.

## Isolated sink test (exact code from wysiwyg.ts:822-824 htmlToPlain + jQuery .html())
- innerHTML_detached (inline onerror) fired: FALSE
- jquery_html (inline onerror) fired:      FALSE
- attached element, INLINE onerror fired:  FALSE   <- blocked by CSP even when attached
- attached img, JS addEventListener error: TRUE    <- load attempted, handler allowed (not inline)
- detached img, JS addEventListener error: TRUE    <- detached node DOES attempt load
- <svg onload> inline fired:               FALSE   <- blocked by CSP
Conclusion: the img/svg loads happen, but the *inline handler* that the XSS payload needs is
neutralised by CSP (no unsafe-inline). htmlToPlain also uses a detached node and only reads text.

## Stored HTML in KnowledgeBaseArticle.body (isHtml=true), viewed in detail mode
Server stored body RAW/unsanitised (confirmed in API response).
Rendered client-side inside <iframe sandbox="">:
- script fired (window.__XSS_KB / document.title): FALSE
- img onerror attribute present after render:       FALSE  (DOMPurify stripped it)
- svg onload attribute present after render:         FALSE  (stripped)
- <a href="javascript:..."> href after render:       null   (stripped)
- <style> tag survived:                              TRUE
- inline style="position:fixed..." survived:         TRUE   -> red overlay, but CONFINED to the
  sandboxed iframe rectangle (cannot cover real app chrome).
Three independent layers: DOMPurify + iframe sandbox="" + CSP.

## Stream Note markdown (real ViewHelper.transformMarkdownText sink)
Input:  test <img src=x onerror="..."> [l](javascript:alert(1)) <script>...</script> **b**
Output: <p>test &lt;img ... &gt; and <a>l</a> and &lt;script&gt;...&lt;/script&gt; <strong>b</strong></p>
=> raw HTML escaped, javascript: link stripped (anchor has no href), markdown bold OK. Safe.

## Unauthenticated entry points (reflected XSS probe, URL-encoded payload)
unsubscribe/confirmOptIn/eventConfirmation/campaignUrl/campaignTrackOpened x {id,hash,emailAddress,...}
=> all HTTP 400/404 with minimal error body ("No item." / "404 Page Not Found"); payload NOT reflected.
Params are used only as DB-lookup keys.
