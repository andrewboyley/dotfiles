# dotfiles

Managed with [chezmoi](https://chezmoi.io). Targets CachyOS / Arch.

## Setup

```sh
sudo pacman -S chezmoi git
chezmoi init --apply git@github.com:andrewboyley/dotfiles.git
```

`--apply` writes the files and runs the setup scripts below, which prompt for sudo.

Updating later: `chezmoi update`. Previewing changes first: `chezmoi diff`.

## What's in here

| Path | For | Needs |
|------|-----|-------|
| `~/.config/hypr/` | Hyprland config + custom binds | `hyprland`, DankMaterialShell (`dms`), `alacritty` |
| `~/.config/herdr/config.toml` | herdr | `herdr` |
| `~/.tmux.conf` | tmux (mouse on) | `tmux` |
| `~/.config/opencode/opencode.jsonc` | OpenCode | see below |
| `~/.config/OrcaSlicer/user/default/` | Ender-3 S1 Plus machine + process profiles | `orca-slicer` |
| `~/.local/share/com.pais.handy/settings_store.json` | Handy (speech-to-text) settings | `handy` |

### Hyprland / DMS

`hyprland.lua` requires `dms/colors`, `outputs`, `layout`, `cursor`, `binds` and `windowrules`. DMS generates those, so they are not in this repo; only `dms/binds-user.lua` is. Start DMS once before Hyprland loads cleanly.

### OpenCode

Install these by hand; they are not managed here:

- `npm i -g context-mode` (config points at `~/.local/lib/node_modules/context-mode/server.mjs`)
- the Hindsight plugin at `~/.hindsight/coding-agents`
- the API key in `~/.config/opencode/.omniroute.key` (secret, never commit it)

## Setup scripts

chezmoi runs these when they are first applied and again whenever their contents change.

- `run_onchange_install-uinput.sh`: makes `/dev/uinput` writable by the `input` group so Handy can type. Add yourself to it: `sudo usermod -aG input $USER`, then log out and back in.
- `run_onchange_setup-packet.sh`: pins Packet (Quick Share) to port 9300 and opens 9300/tcp and 5353/udp in ufw for `192.168.1.0/24`. Needs `packet` and `ufw` installed. Change the subnet if the LAN differs.
