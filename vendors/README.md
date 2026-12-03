# vendors/

One folder per third-party agent CLI (Antigravity, …). Adding or removing a vendor
touches only its folder: the Dockerfile and entrypoint pick folders up generically.

```
vendors/<name>/
  install.sh   build time, run as `claude` (bash). Put the binary in ~/.local/bin, print its version.
  persist      optional. $HOME-relative paths (one per line, # comments) holding login/config/sessions.
  README.md    what it is, how to log in, quirks.
```

## How it is wired

- **Build** (`claude.Dockerfile`, section 3): `vendors/` is copied to
  `/usr/local/share/vendors/` and every `*/install.sh` runs. Refresh all vendor CLIs
  with `--build-arg VENDORS_CACHE_BUST=<new value>`.
- **Start** (`entrypoint.sh`, step 0b): each path `p` listed in `<name>/persist` becomes a
  symlink `~/p → ~/workspaces/.vendors/<name>/p` on the PVC. If the rootfs already holds
  a real directory there, its files are copied over first without overwriting PVC files.
  No chart or compose change is needed: `~/workspaces` is already persisted.

## Not yet moved here

Kilo CLI predates this layout: it is installed inline in `claude.Dockerfile` and
persisted through dedicated `kilo/*` subPath mounts in the chart and compose file.
