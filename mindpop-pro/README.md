# MindPop Pro — independent web app

**First release / private beta.** Original professional interface, not a copy of an existing product. MindPop is a working name; mindpop.com belongs to an unrelated business. The project is host-independent Node.js, with no ChatGPT runtime or API dependence.

## Run locally (Windows / macOS / Linux)

Install Node.js 24 LTS, unzip this project, and open a terminal in its folder. Copy `.env.example` to `.env`, set your own unique owner email and password (12+ characters), then run:

```
node --env-file=.env server.mjs
```

Open http://localhost:3000. If you sign in with your configured administrator account, you can create free access codes and grant or revoke complimentary accounts. The actual code is shown only once; store it privately. Codes can expire and have limited uses; revoking a code prevents further redemptions, not previously granted access. Revoke a person's free access in the accounts list. A paid subscription remains independent of free access.

## Deploy without ChatGPT

1. Create a dedicated private GitHub repository, upload these project files to its main branch (do NOT upload `.env` or the `data` directory).
2. Connect that repository in Render. Choose **New Blueprint** and select this repo. The supplied `render.yaml` requests a free test web service without a persistent disk. Accounts, maps and codes can reset on restart. Billing is disabled by FREE_BETA=1. Export your test work and do not put sensitive data in the beta. For production, use persistent storage and review costs first.
3. Fill in ADMIN_EMAIL and ADMIN_PASSWORD_HASH in Render's secret/environment settings, using a salted scrypt hash in the server-supported format. For local use set ADMIN_PASSWORD instead. Keep your password private. The first launch initializes the account. After initialization, remove ADMIN_PASSWORD from the service environment if desired; it is not a password-reset mechanism.
4. Deploy and open the exact HTTPS `onrender.com` URL shown by your service. The app uses Render's `RENDER_EXTERNAL_URL` automatically. Confirm `/health` returns `{ "ok": true }`. Do not guess the final URL if a name collision occurs.
5. If you acquire a domain, add it in Render's Custom Domains, configure the DNS record indicated there, then set `APP_URL` to the canonical HTTPS origin, with no trailing paths. Redirect visitors from the old origin to the new one at the hosting layer. The existing mindpop.com is not available to assume or use.

## Configure paid membership (CAD $4.99/month)

Create a Stripe account and use **test mode first**. In Stripe create a recurring monthly CAD 4.99 price. In the Render environment add `STRIPE_SECRET_KEY`, `STRIPE_PRICE_ID` and `STRIPE_WEBHOOK_SECRET`; never put the values in source control. The app enables checkout only when all three are set. Configure hosted Customer Portal in Stripe, including cancellation options. Add webhook endpoint `https://YOUR-ACTUAL-HOST/api/webhook` for `customer.subscription.created`, `customer.subscription.updated` and `customer.subscription.deleted`. Set the endpoint's signing secret as STRIPE_WEBHOOK_SECRET. Do an end-to-end test of payment, cancellation and failed payment before enabling live keys. The checkout price is determined by the Stripe price ID, not UI label; verify amount and currency in Stripe. The UI label is PRICE_LABEL. Subscription updates are signature-checked and current status is fetched from Stripe; only active/trialing memberships unlock saved maps. No card details handled by this server.

## Included

- Public landing page and interactive demo, no account required to try.
- Editable canvas, drag and pan, zoom, connect/disconnect ideas, notes, colours, undo/redo, templates, outline, download PNG/JSON/plain text.
- Account passwords hashed with scrypt; HTTP-only session cookies; origin checks; request throttling; server-side authorization for all saved maps and admin endpoints.
- Private account-scoped maps with autosave to a local SQLite database. No cross-user sharing or real-time collaboration yet.
- Invite code generation, limits, expiry, revocation, account-level free access controls.
- Stripe checkout, portal and signed webhook integration, not configured/tested against an actual Stripe account yet.

## Beta limitations and launch checklist

This release is intended for low-risk private beta use, not a certified medical or enterprise service. Do not store identifiable patient information, personal health information or sensitive school/student records. Healthcare templates are for education and non-identifying workflows only. Before opening public registration, implement verified email addresses, password reset, support and deletion/export requests, operational backup and restore rehearsals, rate limits at the edge, published terms/privacy notices, logging/monitoring, independent security review, and jurisdiction-specific privacy/medical compliance assessment. Real-time team collaboration and SSO are later releases. Choose a unique cleared name before investing in branding. SQLite plus persistent disk suits a small single-instance beta; migrate to managed database and redundant infrastructure before scaling. Test the Stripe integration in a sandbox and confirm billing terms and taxes before accepting live payments.

Run the automated access-control integration test with `npm test`. Browser smoke test may be performed on the deployed URL manually by checking demo, registration with an owner-generated code, map creation and editing, export, signout, and map persistence after restart.

## Account verification and web research (new release)
Open Admin → Account verification. Select manual approval or automatic email verification. Automatic is preferred but safely falls back to manual until a configured email sender is available. Pending accounts cannot redeem access codes, subscribe or save maps until verified. The owner is pre-approved. Existing accounts are preserved as approved on a real database migration. If a friend code is submitted at signup, it is validated immediately and consumed only on approval; if the code expires or runs out first, the user can redeem a new code. Rejected accounts cannot access the workspace.

To enable automatic verification, create a Brevo account, verify a sender you control, and add `BREVO_API_KEY` and `EMAIL_FROM` in the Render service Environment tab. Alternatively use `RESEND_API_KEY` and a verified sending domain. Never commit secret keys. To activate bot challenges, create a Cloudflare Turnstile managed widget for the exact public hostname and configure `TURNSTILE_SITE_KEY` and `TURNSTILE_SECRET_KEY`. Without keys, manual approval, rate limiting and registration honeypot remain active; Turnstile is not active.

For live results within the right-side research panel, configure `BRAVE_SEARCH_API_KEY` using a Brave Search API subscription. Set provider usage limits before launch. Without a key, the research panel opens a genuine web search in a separate browser tab; it never fabricates results. Search result snippets are not independently verified; inspect original sources before drawing conclusions.

Workspace background themes (Christmas is the default for new maps), editable idea text, custom idea colours, shape selectors, local attachments and plain text notes are included. Choose an idea to import a PNG/JPEG/WebP/GIF photo, general downloadable file or TXT/MD/CSV notes. File cap: 250 KB per attachment, 10 attachments per idea, 850 KB total base64 attachment data per map. Export JSON to back up attachments; PNG includes the map's theme and node designs but not attached media. Do not upload sensitive data; free hosting can reset accounts, codes, and work at any time.
