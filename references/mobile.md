# Mobile — the phone surface

Two pieces, both in the vault: a page the Mac serves over Tailscale, and an iOS app that
wraps that page in a shell.

| Path | What it is |
|---|---|
| `OS/Mobile/server.py` | The page: Brief · OKR · Ledger · Inbox · Send. Reads `OS/Briefs/`, `Career/OKR/Career - OKRs.md` (alignment source), `OS/Ledger.md`, the mobile inbox. |
| `OS/Mobile/assets/` | The OS mark. `os-icon.svg` / `os-mark.svg` are source; the PNGs are rasterized from them. |
| `OS/Mobile/app/` | Expo client (SDK 57) wrapping the page. Tracked by the vault repo. |

## Reaching it

```bash
cat ~/.os-mobile-token                    # bearer token, mode 600
curl -s -o /dev/null -w '%{http_code}\n' "http://127.0.0.1:8765/health" \
  -H "Authorization: Bearer $(cat ~/.os-mobile-token)"
```

- URL: `https://macbook-pro-1.tailfb802d.ts.net/?token=<token>` — tailnet only
  (`tailscale serve`, never Funnel), so the phone must be signed into Tailscale.
- LaunchAgent `com.seyhun.os-mobile` in `~/Library/LaunchAgents/` runs the server on
  `127.0.0.1:8765`. The Mac must be awake; if it slept, retry before debugging.
- Auth: `?token=` or `Authorization: Bearer`. `/icon.png` is deliberately public.
- Appearance: `?theme=auto|light|dark`; `auto` follows the OS. The app passes its own.
- Framing: the app requests `?embed=1`, which hides the page's own brand row — the shell
  bar above it already carries the mark, the name and the masked host. Standalone browser
  use is unchanged. The flag rides along on the page's own links and its send form, so it
  never flickers back while you use it inside the app.
- After editing `server.py`: `launchctl kickstart -k gui/$(id -u)/com.seyhun.os-mobile`.

## What it may write

One thing only: it appends entries to `Content/Collect/Mobile - Inbox.md`. No sends, no
pulls, no other vault writes, no reads beyond the brief, the OKRs, the ledger and that inbox.
Entries arrive untriaged — triage them at read-first step 6.

## Never

- Never paste the token into chat, a brief, the ledger, or a prep file. It is a
  credential, and `references/vault.md` redaction rules apply to it like any other.
- If it surfaces anywhere it should not, rotate it and restart the agent.

## Constraints worth knowing

- The vault is iCloud-synced, so the app's generated trees (`node_modules/`, `ios/`,
  `build/`) live outside it, parked at `~/Archive/os-mobile-app/`. To build, copy
  `OS/Mobile/app/` out of the vault; the verified recipe is `OS/Mobile/app/scripts-device.md`.
- The app is iOS-only. A standalone install needs a trusted developer certificate on the
  phone once per certificate.
- The app is a viewer plus settings; all rendering and all writing happen in the page.
- Its setup screen prefills the tailnet URL from a shipped default in `App.tsx`, so a fresh
  install normally needs only the token pasted once — that lands in the keychain.
  `EXPO_PUBLIC_OS_HOST` / `EXPO_PUBLIC_OS_TOKEN` prefill more at build time, but the token
  one inlines into the JS bundle: keep it in the build shell, out of the vault.
