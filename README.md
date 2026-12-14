# Demo training vendor (simulates Respect HQ)

A one-page fake "training vendor" with real auth (Supabase) that signs members in through the ServiceNow OIDC provider. Fake vendor name on purpose: it simulates the flow, it doesn't copy Respect in Sport.

## Setup (about 15 minutes)
1. Supabase: new free project. Authentication > Sign In / Providers > New Provider > Auto-discovery (OIDC):
   identifier `custom:servicenow`, client ID `respect-hq-staging`, client secret (secrets.txt), issuer `https://jyuscoutscanadaprodaus.service-now.com/api/x_snc_sso_oidc_p_0/oidc`. Copy the Callback URL it shows.
2. ServiceNow: add that callback URL to `x_snc_sso_oidc_p_0.redirect_uris` (comma, no spaces).
3. Supabase: Authentication > URL Configuration: Site URL `http://localhost:3000`, and add `http://localhost:3000/**` to Redirect URLs.
4. index.html: set SUPABASE_URL and SUPABASE_ANON_KEY (Project Settings > API; the anon key is public, OK in a page).
5. Run it: in this folder, `python3 -m http.server 3000`, open http://localhost:3000

## Demo script
- Click "Sign in with ServiceNow" → ServiceNow (already logged in, nothing to type) → back on the vendor page with your name, courses, and the claims received.
- Seamless version (what members will see): open `http://localhost:3000/?start=1&course=activity-leader`. It goes straight to ServiceNow and back, and highlights the course. You can put this link in a ServiceNow portal widget or a plain link.
- Show Supabase > Authentication > Users: the vendor created the account from the ServiceNow ID token.
