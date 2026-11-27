# Application Selection Proposal – Assignment #1

**Course:** Information Security in the AI Era (RUNI MSc CS)
**Team:** Amit Bar Cohen, Ori Zilber, Yarin Shitrit
**Date:** 2026-11-26

## 1. Application
**EspoCRM** – open-source CRM (customer, lead, opportunity, case and email management).
Repository: https://github.com/espocrm/espocrm

## 2. Version
Release **10.1.4**, Git commit `87b51c760301e9d4325236fb4742866ffb1baf56` (tag `10.1.4`).
The Docker image used for the running instance is `espocrm/espocrm:latest`, digest `sha256:5f8fa9a708893b9fbfe55a778f24c952a6a73b94c97fb126eccd21aa936c878c`, labelled 10.1.4. The same version is used throughout the assignment. No local modifications to the application code.

## 3. Technologies and architecture
- **Backend:** PHP 8.4, custom framework (`Espo\Core`) on Slim 4, custom ORM with its own SQL composer (PDO), Apache 2.4.
- **Database:** MySQL 8.0.
- **API:** REST (`/api/v1`) plus public entry points (`?entryPoint=…`).
- **Frontend:** single-page app (Backbone, jQuery, Handlebars), with marked, DOMPurify and Summernote.
- **Other:** Handlebars-based email/PDF templating (dompdf), an admin Formula scripting language, CSV import/export, background-job daemon.

## 4. Installation method
Docker Compose with three services (`mysql`, `espocrm`, `espocrm-daemon`), bound to `127.0.0.1:8080`. The source is cloned separately from the upstream tag for code review and SAST.

## 5. Components to investigate
1. **List/search query layer** – `where`, `orderBy`, `textFilter` and `select` handling (`Core/Select/*`, `ORM/QueryComposer`).
2. **Stream / Notes** – user posts rendered as Markdown (`client/src/views/stream`, `view-helper.js`).
3. **Lead Capture** – the unauthenticated public API and web-to-lead forms (`Tools/LeadCapture`, `EntryPoints/LeadCaptureForm`, `ConfirmOptIn`).
4. **Templates and PDF/email rendering** – Handlebars `Htmlizer`, `EmailTemplate`, `Pdf` entry point.
5. **HTML/WYSIWYG fields and email bodies** – client-side sanitization and rendering (`wysiwyg.ts`).

## 6. Relevance to injection and XSS
| Component | Injection | XSS |
|---|---|---|
| 1. Query layer | Client-controlled filter expressions, ORDER BY and full-text search are turned into SQL | – |
| 2. Stream/Notes | – | Stored XSS: user content rendered as raw HTML after Markdown and DOMPurify, with extra string handling around the sanitizer |
| 3. Lead Capture | Public input stored and reused | Unauthenticated stored XSS reaching staff views; entry-point pages render server data through client templates (reflected/DOM) |
| 4. Templates/PDF | Template-expression injection (Handlebars helpers, SafeString) | HTML output in email/PDF |
| 5. WYSIWYG/email | – | The API accepts raw HTML; the only sanitizer is on the client (DOMPurify), so DOM-based and stored XSS paths need checking |

OS command injection appears to have a minimal surface (only fixed-argument `Process` calls found). We will confirm this and report it as a negative result if so.

## 7. Local execution confirmation
Confirmed. EspoCRM 10.1.4 is installed locally in Docker, the admin login works, and the instance is seeded with test data (accounts, contacts, leads, opportunities, cases, tasks, notes). All testing is done on this local instance only. Any real vulnerability will be reported to the EspoCRM maintainers before anything is published.

## 2.2 Technology stack (report-template table)

| Component | Technology / Version |
|---|---|
| Programming language | PHP 8.4 (requires 8.3–8.5); client TypeScript/JavaScript |
| Framework | Custom `Espo\Core` framework on Slim 4; Symfony Routing/Process/Mailer/HttpFoundation |
| Database | MySQL 8.0 (MariaDB / PostgreSQL also supported); custom ORM (`Espo\ORM`) over PDO |
| Web server | Apache 2.4 (Docker image) |
| Frontend framework | Backbone + jQuery SPA with Handlebars templates; marked (Markdown), DOMPurify, Summernote (WYSIWYG) |
| Other relevant components | `devtheorem/php-handlebars` (email/PDF templates), dompdf (HTML→PDF), Ratchet/ZMQ WebSocket, laminas-ldap, phpspreadsheet/openspout (import/export), Formula scripting engine |

**Version lock:** EspoCRM release **10.1.4**, Git commit `87b51c760301e9d4325236fb4742866ffb1baf56` (tag `10.1.4`), used unchanged across every phase and every tool comparison.
