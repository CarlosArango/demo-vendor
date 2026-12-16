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

## Email and password accounts (sign up page)
The vendor can also have its own accounts, to test what happens when a member who already has a vendor account signs in with ServiceNow for the first time.
- Sign up page: `/?view=signup` (name, email, password). Sign in with email is on the main page, under the ServiceNow button.
- Supabase: Authentication > Sign In / Providers > Email must be enabled. "Confirm email" on = the user must click the email link before signing in; off = signed in right away (easier for demos).
- Add the Vercel URL (and `http://localhost:3000/**`) to Authentication > URL Configuration > Redirect URLs, so the confirmation link can come back to the page.
- Linking: Supabase links a new sign-in to an existing user with the same email automatically. If the email/password account was never confirmed, Supabase removes that unconfirmed identity when it links (protection against account takeover). The signed-in page shows "linked sign-ins" so you can see the result.
- Use fake or test emails only.

## Course modules (prove it's the same person)
Each course has 3 modules with a checkbox. Ticks are saved per vendor user in the Supabase table `course_progress`.
- Setup once: run `supabase/course_progress.sql` in Supabase > SQL Editor (table + row-level security: each user sees only their own rows).
- Test: sign in, tick some modules, sign out, sign in again (with ServiceNow or with email). If the same ticks show, the vendor recognised the same person. A different ServiceNow user, or a changed `sub`, shows an empty course.
- Check in Supabase > Table Editor > course_progress: `user_id` is the vendor user ID shown on the page.
