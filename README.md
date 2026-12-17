# Detective Mehul — Original 2D Mystery Game

A browser-first cartoon detective puzzle game. First playable episode: **Case 001 — The Vanishing Sapphire**.

## Current build

- Original illustrated Royal Haveli investigation scene.
- Four clickable clues and an evidence board.
- Three suspects with interactive interviews and dialogue choices.
- Final deduction and case-complete screen.
- Responsive desktop and mobile layout.
- Local progress saving plus Supabase cloud progress for signed-in players.
- Email/password account creation and sign-in.
- Google OAuth button (requires enabling Google provider in Supabase).
- No external game images, copied stories, or video content.

## GitHub Pages deployment

A workflow at `.github/workflows/pages.yml` checks inline JavaScript syntax and deploys the repository root when code is pushed to `main`.

1. Open **Settings → Pages** in this repository.
2. Under **Build and deployment → Source**, select **GitHub Actions**.
3. Save. Subsequent pushes to `main` deploy automatically.

Expected URL: https://ar5212773-ctrl.github.io/Detective-Adarsh-Detective-Game/

## Supabase project

Project URL: `https://knjisjycgxawptlawzpt.supabase.co`

The `player_profiles` and `game_progress` tables have been created. Both have RLS enabled. Only authenticated users can access their own rows; anonymous table access has been revoked. The browser uses the Supabase **publishable** key only.

### Authentication settings

In **Supabase → Authentication → URL Configuration** add this to the Redirect URLs allow list:

`https://ar5212773-ctrl.github.io/Detective-Adarsh-Detective-Game/`

Email/password sign-in and sign-up are wired in the website. When email confirmation is enabled, users need to confirm their email before signing in.

### Enable Google sign-in

1. In Supabase, open **Authentication → Sign In / Providers → Google**.
2. Create a Web OAuth client in Google Cloud Console.
3. Add the website origin `https://ar5212773-ctrl.github.io` as an authorized JavaScript origin.
4. Add the Supabase callback URL shown in the Google provider panel as an authorized redirect URI in Google Cloud.
5. Paste the Google Client ID and Client Secret in the Supabase Google provider settings and enable the provider.

## Run locally

Open `index.html` in a modern browser or serve the repository root with a static web server. Add your local origin to the Supabase redirect URL allow list before testing OAuth locally.

## Security

- Never put the Supabase service-role or secret key in browser JavaScript.
- The publishable key in `index.html` is designed for public clients; RLS is the authorization boundary.
- Do not commit OAuth client secrets.

## Next development

1. Character walking and richer idle/gesture animation.
2. Additional cases, locations, evidence chains and endings.
3. Sound design, settings and accessibility.
4. Multiplayer investigation rooms after single-player progression is stable.
