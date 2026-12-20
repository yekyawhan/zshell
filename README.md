# zshell

`MIT licensed` · a drop-in **Catppuccin Mocha** shell + desktop setup for Ubuntu 24.04 / Linux Mint 22 (Cinnamon):
zsh with a coloured completion dropdown, fuzzy history, a modern CLI stack, git/lazygit, tmux with
session restore, Neovim (LazyVim), a fastfetch shell banner and a fully themed desktop.

![zshell — Catppuccin Mocha terminal setup](docs/hero.png)

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/yekyawhan/zshell/main/install.sh)"
```

---

## Install

**One-liner** (any Ubuntu 24.04 / Mint 22 host):

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/yekyawhan/zshell/main/install.sh)"
```

**Clone first** (recommended — you can read it before it runs):

```bash
git clone https://github.com/yekyawhan/zshell.git ~/.dotfiles && bash ~/.dotfiles/install.sh
```

**Unattended** (no sudo prompt):

```bash
SUDO_PASSWORD='…' bash -c "$(curl -fsSL https://raw.githubusercontent.com/yekyawhan/zshell/main/install.sh)"
```

| Flag | Effect |
|---|---|
| `--dry-run` | print every command, change nothing |
| `--minimal` | shell + CLI tools only (no desktop, no Neovim) |
| `--no-desktop` | skip terminal profile / GTK / Cinnamon theming |
| `--no-nvim` | skip the Neovim config and plugin sync |
| `--no-tmux` | skip TPM plugin installation |
| `--keep-zshrc` | keep your existing `~/.zshrc`, just append the `local.zsh` source line |

> ⚠️ **Your own aliases are safe.** If you already have a `~/.zshrc`, it is copied to
> `~/.zshrc.pre-zshell-<timestamp>` and every alias / export / one-line function in it — plus anything
> in `~/.bashrc` and `~/.bash_aliases` — is carried over into `~/.config/y3kh/local.zsh`, which
> `.zshrc` sources **last**, so your aliases keep working immediately and survive future reinstalls.
> Pass `--keep-zshrc` to leave your existing `~/.zshrc` completely untouched (only the `local.zsh`
> source line is appended). Installer output tells you exactly how many lines it carried over, and any
> line that looks like it holds a secret is skipped and reported instead of being copied.

The installer is designed to be safe to re-run: it preserves existing personal override files and
backs up a replaced `~/.zshrc`. Existing plugin directories are left in place; the installer does not
silently update plugins already cloned on the machine. To update `zsh-autocomplete` manually, run:

```bash
git -C "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autocomplete" fetch --tags
git -C "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autocomplete" checkout --detach 26.08.04
```

`--dry-run` prints the planned commands without executing the wrapped system changes.

## Uninstall

The uninstaller removes zshell-managed **configuration files only**. It does not uninstall packages,
remove binaries, delete Oh My Zsh or plugins, or modify your shell startup and personal override files.

Clone the repository if you have not already, then preview the cleanup:

```bash
git clone https://github.com/yekyawhan/zshell.git ~/.dotfiles
cd ~/.dotfiles
./uninstall.sh --dry-run
```

If the preview is correct, run:

```bash
./uninstall.sh
```

The script moves the managed configuration files into a timestamped backup directory under
`~/.local/state/zshell-uninstall/` rather than permanently deleting them. Review that backup if you
need to restore any configuration.

**Files intentionally preserved:**

- `~/.zshrc`, `~/.zshenv`, `~/.bashrc`, and `~/.bash_aliases`
- `~/.config/y3kh/local.zsh` and `~/.config/y3kh/ssh-hosts.txt` (your aliases and personal settings)
- `~/.oh-my-zsh`, installed plugins, fonts, packages, and system binaries

This is a safe configuration cleanup, not a full system uninstall. Inspect the dry-run output before
confirming the operation.

## What you get

| Area | Contents |
|---|---|
| **Your aliases** | your existing `~/.zshrc` / `~/.bashrc` / `~/.bash_aliases` aliases, exports and one-line functions are **imported into `~/.config/y3kh/local.zsh`** during install — nothing is lost, and the old files are backed up |
| **Shell** | zsh + oh-my-zsh · `zsh-autocomplete` (real-time candidate dropdown while typing) · `zsh-autosuggestions` (inline history suggestions) · `zsh-syntax-highlighting` · `Tab` inserts the top candidate; `↓` opens the completion menu |
| **Prompt** | oh-my-posh with 12 themes (default `atomic`) · powerlevel10k config included · Nerd Font glyphs |
| **History** | **atuin** — SQLite history, fuzzy `Ctrl+R`, per-command duration/directory, Catppuccin theme |
| **CLI** | `eza` (ls with icons + git status) · `bat` (cat, Catppuccin theme) · `fzf` · `zoxide` · `fd` · `ripgrep` · `delta` (git pager) · `duf` · `ncdu` · `btop` · `tree` · `jq` |
| **Git** | **lazygit** themed via `gui.darkTheme` · delta side-by-side diffs · fzf branch switcher (`fgb`) · fzf log browser (`fgl`) |
| **Multiplexers** | **tmux** with Catppuccin status bar, `C-a` prefix, TPM + resurrect + continuum (sessions survive reboot) · **zellij** as an alternative |
| **Editor** | **Neovim + LazyVim** with Catppuccin Mocha, LSP, preinstalled tree-sitter parsers, pinned plugin set (`lazy-lock.json`) |
| **Banner** | **fastfetch** on shell start: OS/kernel/desktop/shell, CPU/GPU/RAM/disk, colour palette. Optional LAN IP / Tailscale / active-VPN modules are configured in `config/fastfetch/config.jsonc` |
| **Desktop** | gnome-terminal profile (Catppuccin palette, transparency, Nerd Font, 1.1 cell height) · GTK theme · recoloured Cinnamon shell theme · Papirus icons · Bibata cursor · generated wallpaper |
| **Fonts** | Nerd Font install + a fontconfig rule that renders Burmese/Myanmar with a Unicode font instead of Zawgyi |

### Prompt themes (oh-my-posh)

All 12 are shipped in `oh-my-posh/themes/` and installed to `~/.ohmyposhthemes/`:

`atomic` (default) · `tokyo` · `jandedobbeleer` · `catppuccin_mocha` · `catppuccin_macchiato` ·
`clean-detailed` · `night-owl` · `powerlevel10k_rainbow` · `robbyrussell` · `agnoster` · `star` · `gruvbox`

```bash
theme-list            # what is available
theme tokyo           # switch this shell
theme-atomic | theme-tokyo | theme-jandedobbeleer   # quick presets
```

### Key bindings

| Key | Action |
|---|---|
| `Tab` | insert the top live completion |
| *typing* | `zsh-autocomplete` shows completion candidates in real time |
| `Ctrl+R` | atuin fuzzy history (`Ctrl+Y` copies the command) |
| `Ctrl+T` | fzf file finder with `bat` preview · `Alt+C` fuzzy cd with `eza` tree preview |
| `Ctrl+G` | ssh host launcher (reads `~/.config/y3kh/ssh-hosts.txt`) |
| `↑` | history search (as configured) |
| `↓` | open/navigate the live completion menu when candidates are available |
| `lg` · `nvim` · `zj` · `btop` · `duf` · `eza` · `batcat` | TUIs and modern tools |
| `vpn-status` | tailnet + VPN + LAN IP + routes |
| `nobanner` / `yesbanner` | suppress / restore the fastfetch banner |

### Autocomplete notes and troubleshooting

The installer now performs a completion-cache recovery and startup self-test:

- Existing `.zcompdump*` files in the home directory and Oh My Zsh cache are moved
  (not deleted) to `~/.local/state/zshell/zcompdump-backups/<timestamp>/`.
- It verifies that the pinned `zsh-autocomplete` plugin files are present.
- After writing the shell configuration, it starts a real interactive Zsh login
  session and checks the required completion functions and the Tab widget.
- If the check detects a startup/cache failure, it backs up any newly generated
  dump and retries once. A persistent failure is reported with diagnostic output;
  it is not silently treated as a successful shell setup.
- `--dry-run` skips live startup checks and does not move or modify cache files.

- `zsh-autocomplete` is sourced before Oh My Zsh; do not move it below
  `source $ZSH/oh-my-zsh.sh`.
- New installs clone the upstream `26.08.04` tag. Existing plugin directories are not overwritten
  or upgraded by a reinstall.
- The Ubuntu `skip_global_compinit=1` setting is appended to `~/.zshenv` once, while preserving
  existing content.
- If the dropdown is missing, verify that
  `$ZSH_CUSTOM/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh` exists, then start a fresh
  interactive Zsh session. Confirm that `zsh-autocomplete` is sourced before Oh My Zsh.
- If Tab or arrow-key behavior differs, inspect the active widgets with `bindkey '^I'`,
  `bindkey '^[[A'`, and `bindkey '^[[B'`. The down-arrow completion menu is context-sensitive;
  it is not the same action as searching command history.
- If characters appear duplicated while typing, temporarily disable custom ZLE widget wrappers and
  test with the native `self-insert` widget. This project intentionally leaves that widget unwrapped.

`--keep-zshrc` preserves your current startup file, so it also preserves its existing plugin setup.
Use it only if that file already sources `zsh-autocomplete` in the required order; otherwise the
repository's autocomplete configuration will not become active.

## Personal overrides — works for any username

The tracked config is machine-agnostic (**no hardcoded `/home/<user>` paths**) and your personal bits
stay out of git. `~/.zshrc` ends with:

```zsh
[[ -r "$HOME/.config/y3kh/local.zsh" ]] && source "$HOME/.config/y3kh/local.zsh"
```

so `~/.config/y3kh/local.zsh` — created from `config/y3kh/local.zsh.example` on first install — always
wins. Put your ssh shortcuts, VPN helpers, wake-on-lan MACs, work paths and project aliases there.

The same applies to the `Ctrl+G` host list: `config/y3kh/ssh-hosts.example.txt` is installed as
`~/.config/y3kh/ssh-hosts.txt`; edit it, or point `Y3K_HOSTS` at your own file.

## Layout

```
install.sh      the installer
uninstall.sh    safe configuration uninstaller (backs up managed config files)
zsh/            .zshrc · .p10k.zsh · oh-my-zsh custom files (dropdown, tools, host launcher)
oh-my-posh/     12 prompt themes (.omp.json)
tmux/           .tmux.conf (Catppuccin status bar; TPM: resurrect + continuum)
nvim/           LazyVim config + lazy-lock.json
config/         fastfetch · atuin (+theme) · lazygit (+theme) · zellij · bat themes · fontconfig
                · y3kh/local.zsh.example · y3kh/ssh-hosts.example.txt
desktop/        style_terminal.sh (terminal profile) · desktop_catppuccin.sh (GTK/Cinnamon/icons/wallpaper)
                · cinnamon-theme/ (recoloured Cinnamon shell theme)
docs/hero.png   the screenshot at the top
```

## Requirements

- Ubuntu 24.04 / Linux Mint 22.x with `apt`, `sudo` and internet access
- Cinnamon for the desktop section (the shell/terminal/CLI parts work on any GTK distro — use `--no-desktop`)
- ~2 GB free for Neovim plugins unless you pass `--no-nvim`
- Outbound access to the GitHub API for the binaries that are not packaged (`fastfetch`, `lazygit`,
  `atuin`, `zellij`, `neovim`, `tree-sitter-cli`)

## Customising

- aliases + fzf/atuin wiring → `zsh/oh-my-zsh-custom/y3kh-tools.zsh`
- completion/dropdown behaviour → `zsh/oh-my-zsh-custom/y3kh-dropdown.zsh`
- lazygit colours → `config/lazygit/config.yml` (colours live under `gui.darkTheme`; `gui.theme` alone is
  ignored by lazygit ≥ 0.66)
- desktop palette → `desktop/desktop_catppuccin.sh`
- terminal profile → `desktop/style_terminal.sh`

After changing anything: `~/.dotfiles/install.sh --dry-run`, then re-run it without the flag.

## Privacy / credentials

This repo was scanned before publishing — every object in its history, not just the tip — for private
and tailnet IPs, MAC addresses, internal hostnames, private domains, credential shapes, personal paths
and email addresses. The only matches are deliberate placeholders (`10.0.0.5`, `aa:bb:cc:dd:ee:ff`
in `local.zsh.example`) and help text that mentions `$SUDO_PASSWORD`.

Nothing here is a credential and nothing points at a private network. The host list is an **example**
file you replace locally, and the sudo password is only ever read from `$SUDO_PASSWORD` (or an
interactive prompt). If you fork this, keep your own machine-specific values in
`~/.config/y3kh/local.zsh`, never in the tracked files.

## Credits

Built on the work of [oh-my-zsh](https://github.com/ohmyzsh/ohmyzsh),
[oh-my-posh](https://ohmyposh.dev), [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions),
[zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting),
[zsh-autocomplete](https://github.com/marlonrichert/zsh-autocomplete),
[fzf](https://github.com/junegunn/fzf),
[atuin](https://atuin.sh), [eza](https://github.com/eza-community/eza), [bat](https://github.com/sharkdp/bat),
[zoxide](https://github.com/ajeetdsouza/zoxide), [delta](https://github.com/dandavison/delta),
[lazygit](https://github.com/jesseduffield/lazygit), [tmux](https://github.com/tmux/tmux),
[LazyVim](https://github.com/LazyVim/LazyVim), [fastfetch](https://github.com/fastfetch-cli/fastfetch),
and [Catppuccin](https://catppuccin.com) for the palette.

## License

MIT — see [LICENSE](LICENSE). Do whatever you like with it.
