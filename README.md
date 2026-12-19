# Scan Pay Print — Cloudflare FREE (3 steps)

1. Cloudflare free account banao: https://dash.cloudflare.com
2. Is folder me ek command chalao — **Windows: `deploy.bat` double-click**,
   Mac/Linux: `bash deploy.sh` (browser me Allow + Owner PIN, bas).
3. Live link milega: **https://scanpayprint.pages.dev** — QR bana kar shop par lagao.

Sab automatic hai: wrangler install, login, D1 database, tables, secrets,
Worker API + Pages deploy. Owner Satish Chand Yadav, WhatsApp 7309737309,
UPI vsatishyadav7309-2@oksbi, rates default set hain.
Razorpay optional hai (deploy time puchega, Enter = skip, UPI/cash chalega).

---
# Scan Pay Print Kiosk — Cloudflare FREE Deploy

Customer QR scan → upload → size/colour/copies → UPI/Razorpay/cash pay →
token → owner queue → shop PC print-agent silent print.
Owner: **Satish Chand Yadav**, WhatsApp **7309737309**, UPI **vsatishyadav7309-2@oksbi**.

> ⚠️ Sach baat: Ye package ready hai, lekin live push sirf tumhare
> Cloudflare account se hoga. Password/token chat me mat bhejo.
> Neeche ke steps khud chalao (15–20 min), ya apne PC par Muse ko
> screen share karke guide karwao.

## Free limits (Cloudflare free tier)
- Workers: 100,000 requests/day free
- D1: 5 GB storage, 5M rows read/day, 100k rows write/day free
- Pages: unlimited static requests, 500 builds/month free
- R2 (optional, badi files): 10 GB free, **lekin enable karne par card
  details maang sakta hai** — isliye default file D1 me base64 (~1.5 MB limit)
- Domain: `*.pages.dev` + `*.workers.dev` bilkul free. Apna domain
  (jaise satishprint.in ~₹616–899/yr) baad me jod sakte ho.

## Deploy steps (exact)
1. https://dash.cloudflare.com par free account banao (email verify).
2. PC par Node.js install karo, phir:
   ```
   npm install -g wrangler
   wrangler login
   ```
   Browser khulega — apne account se Allow karo.
3. Is folder me aao, D1 database banao:
   ```
   wrangler d1 create scan-pay-print-db
   ```
   Output me `database_id` milega — `wrangler.toml` me
   `REPLACE_WITH_ID_FROM_WRANGLER_D1_CREATE` ki jagah wo id daalo.
4. Tables banao:
   ```
   wrangler d1 execute scan-pay-print-db --remote --file=schema.sql
   ```
5. Secrets set karo (har command ke baad value type karo, chat me nahi):
   ```
   wrangler secret put OWNER_PIN
   wrangler secret put AGENT_TOKEN
   ```
   Razorpay hai to ye bhi (nahi hai to skip — UPI/cash chalega):
   ```
   wrangler secret put RAZORPAY_KEY_ID
   wrangler secret put RAZORPAY_KEY_SECRET
   wrangler secret put RAZORPAY_WEBHOOK_SECRET
   ```
6. Worker API deploy:
   ```
   wrangler deploy
   ```
   URL milega: `https://scan-pay-print-api.<account>.workers.dev`
   Test: browser me `<url>/api/health` kholo → `{"ok":true...}`
7. Frontend Pages par deploy:
   ```
   wrangler pages deploy public --project-name scan-pay-print
   ```
   URL milega: `https://scan-pay-print.pages.dev` ← **yehi client link hai**
8. Client link kholo → neeche "API URL" me Worker URL daal kar Save karo.
   (Har naye phone par ek baar — ya `public/index.html` me
   `localStorage.getItem('apiBase')` ki jagah apna Worker URL hardcode
   karke dobara deploy karo, phir kisi ko kuch nahi daalna padega.)
9. QR banao client link ka: `https://scan-pay-print.pages.dev/?mode=photocopy`
   (photocopy preset), `?mode=autoprint`, `?mode=colour`, `?mode=photo`.
10. Razorpay webhook (gateway ho to): Razorpay Dashboard → Webhooks →
    URL `<worker-url>/api/razorpay/webhook`, event `payment.captured`,
    secret wahi jo step 5 me dala.
11. Print-agent (shop PC): Python + SumatraPDF install karo,
    `print-agent/config.ini.example` ko `config.ini` banao (Worker URL +
    AGENT_TOKEN + printer naam), phir `python agent.py` chalao.
    Auto-start: Task Scheduler me "At log on" task banao.
12. Custom domain (optional, paid): Pages project → Custom domains →
    apna domain jodo, DNS Cloudflare khud set kar dega.

## Test checklist
- [ ] `/api/health` ok
- [ ] Client link se ₹5 photocopy order → token P-101 type
- [ ] UPI app button amount bhara khulta hai
- [ ] Owner PIN se queue, Paid confirm → customer track Paid
- [ ] Agent poll me paid job, silent print, Ready

## Files
- `worker/src/index.js` — API (orders, price, token, owner, printers, agent, Razorpay)
- `schema.sql` — D1 tables
- `wrangler.toml` — Worker + D1 binding (R2 optional note ke saath)
- `public/index.html` — customer + owner page
- `print-agent/` — Windows silent print agent
