# Detective Mehul — An Original Mystery Game

A browser-first 2D cartoon detective puzzle game. The first playable case is **Case 001: The Vanishing Sapphire**.

## Current build

- Original illustrated Royal Haveli investigation scene.
- Four clickable clues and a case evidence board.
- Three suspects with branching question/answer interactions.
- Final deduction and case-complete screen.
- Responsive desktop/mobile layout.
- Local save using browser localStorage.
- Optional sound cues generated in-browser.
- No external game assets or copyrighted story/video content.

## Run locally

Open `index.html` in a modern browser, or serve this folder with any static web server.

## GitHub Pages

In the repository, open **Settings → Pages**. Select **Deploy from a branch**, choose **main** and **/(root)**, then Save. The expected URL is:

`https://ar5212773-ctrl.github.io/Detective-Adarsh-Detective-Game/`

GitHub Pages must be enabled in repository settings before this URL is live.

## Supabase backend (next phase)

The SQL starter schema is in `supabase/schema.sql`. It creates private per-user profile and game-progress tables with Row Level Security. Apply it in the Supabase SQL Editor, then provide the Supabase Project URL and publishable/anon key to wire up authentication and cloud saves.

Do not put a service-role key in browser code.

## Roadmap

1. Supabase email/Google sign-in and per-user cloud saves.
2. Character movement/idle/walk animations and expressive dialogue scenes.
3. More cases with unique locations, puzzles, evidence chains and endings.
4. Audio/music, accessibility settings and quality testing.
5. Optional multiplayer investigation rooms after the single-player case system is stable.
