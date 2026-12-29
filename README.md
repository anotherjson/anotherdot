# anotherdot

Dotfiles for an Arch Linux + Hyprland desktop, themed [Solarized Osaka].
Managed with [GNU Stow], with a few special-case deploys (Claude, Firefox)
driven by [`just`].

[Solarized Osaka]: https://github.com/craftzdog/solarized-osaka.nvim
[GNU Stow]: https://www.gnu.org/software/stow/manual/
[`just`]: https://github.com/casey/just

## Layout

Each top-level directory is a stow package mirroring its target path inside
`$HOME`.

| Package | Configures |
|---|---|
| `hypr` | Hyprland (Lua config) — binds, idle/lock, launcher + hyprtoolkit theme, scripts |
| `waybar` | Status bar |
| `fontconfig` | Default font families: FiraCode Nerd Font with Noto fallbacks |
| `kitty` | Terminal (primary) |
| `wezterm` | Terminal (alternate) |
| [`nvim`](nvim/README.md) | Neovim |
| `zsh` | `.zshrc`, aliases |
| `starship` | Shell prompt |
| `gtk` | GTK 3/4 + libadwaita theming |
| `firefox` | userChrome / userContent (symlink-based — see below) |
| [`claude`](claude/README.md) | Claude Code config (copy-based) |
| `gemini` | Gemini CLI config |
| [`opencode`](opencode/README.md) | opencode TUI agent (bundled free model, no account) |
| `udiskie` | Removable-media automount tray |
| `backgrounds` | Wallpapers |

Platform-specific setup quicknotes live in [`guides/`](guides/):
- [`guides/host-config.md`](guides/host-config.md) — typed bootstrap +
  per-host autodetect
- [`guides/hypr-lua-rebuild-plan.md`](guides/hypr-lua-rebuild-plan.md) — plan,
  decisions and recovery steps for the Hyprland 0.57 Lua rebuild
- [`guides/arch.md`](guides/arch.md) — Arch nvim/pyenv quicknotes
- [`guides/macbook-air-ubuntu.md`](guides/macbook-air-ubuntu.md) — legacy
  MacBook Air on Ubuntu

## Theming

All apps share the [Solarized Osaka] palette — pinned upstream by
`craftzdog/solarized-osaka.nvim` for nvim, mirrored by hand into kitty, wezterm,
waybar, swaync, gtk, the hyprtoolkit apps (`hyprtoolkit.conf`), and firefox
userChrome. Window transparency is set via Hyprland window rules (`opacity`),
not per-app rgba, since most apps don't composite alpha through to the desktop.
Font is FiraCode Nerd Font everywhere: the `fontconfig` package maps the generic
families to it (Noto fills in missing scripts, CJK and emoji), and waybar, kitty
and hyprlock pin it explicitly.

## Bootstrap

Requires `git`, `just`, and an AUR helper (`yay`) already installed. Clone the
repo, then bootstrap from inside it:

```zsh
git clone https://github.com/anotherjson/anotherdot.git ~/.dotfiles
cd ~/.dotfiles
just bootstrap
```

Defaults to the `base` bundle. Pass `production`, `gaming`, or `all` as a
positional argument to install more — e.g. `just bootstrap all`. See
[`guides/host-config.md`](guides/host-config.md) for what each bundle includes,
how the machine-local monitor file and the waybar autodetect work, and the
layout of the Hyprland Lua config.

Bootstrap also makes a few system-level changes after the package install:
sets the login shell to zsh, enables `udisks2` (for the udiskie automount
tray), and on machines without a display manager it configures TTY1
autologin and hardens sshd (drop-in disabling password auth + root password
login, if sshd is active). See
[`guides/host-config.md`](guides/host-config.md) for the boot model.

## Day-to-day commands

```zsh
dots stow <pkg>      # stow a single package
dots restow <pkg>    # unstow + stow (after package changes)
dots unstow <pkg>    # remove the symlinks
dots stow-bundle     # stow every package for the given type
dots deploy          # stow-bundle + host-init + (production: claude + firefox)
dots update          # arch-update, then nvim plugins/parsers/mason tools
dots update-nvim     # nvim side only; rewrites lazy-lock.json + mason-lock.json
dots update-pr       # branch + commit + PR for the lockfile changes
dots clean           # prune plugins/tools dropped from the nvim config
```

## Firefox config

Firefox uses `userChrome.css` for Solarized Osaka UI theming. It can't be
stowed because the profile path contains a random ID, so it's symlink-based.

**One-time setup** — enable custom stylesheets in `about:config`:

```
toolkit.legacyUserProfileCustomizations.stylesheets = true
```

**Deploy** — link `firefox/chrome/` into your active profile:

```zsh
dots firefox-deploy
```

Restart Firefox to apply.
