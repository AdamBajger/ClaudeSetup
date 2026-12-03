# Antigravity CLI (`agy`)

Google's terminal agent (replaced Gemini CLI in May 2026). Upstream:
https://github.com/google-antigravity/antigravity-cli

## Log in (once per PVC)

The OAuth token is stored in `~/.gemini/antigravity-cli/antigravity-oauth-token`, which
`persist` keeps on the PVC, so login survives pod restarts.

1. Start it in tmux: `tmux new-session -d -s agy -x 1200 -y 60 agy`, then press Enter
   on "1. Google OAuth".
2. Get the sign-in URL on **one line** (~700 chars; opening it from a wrapped pane or
   chat truncates it → Google answers `400 invalid_scope`):
   `tmux capture-pane -t agy -p -J -S -200 | tr -d '\n ' | sed 's#https://accounts#\nhttps://accounts#g' | grep -oE '^https://accounts\.google\.com/o/oauth2/auth.*state=[A-Za-z0-9_-]{22}' | tail -1`
3. Open it, sign in, copy the authorization code from the `antigravity.google` page.
4. Type the code in without bracketed paste: `tmux send-keys -t agy -l '<code>'; tmux send-keys -t agy Enter`.
   Pasting into an attached pane crashed `agy` once.

## Quirks

- The upstream installer prints "installed at ~/.local/bin/agy" even when `--dir` points
  elsewhere, and appends PATH lines to `~/.bashrc` / `~/.profile` (harmless here: the
  image overwrites `~/.bashrc`).
- Has its own updater (`~/.gemini/antigravity-cli/updater/`); the baked binary is
  refreshed by rebuilding with `VENDORS_CACHE_BUST`.
