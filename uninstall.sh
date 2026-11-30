#!/usr/bin/env bash
# Safe zshell config cleanup. Does not remove personal shell files or packages.
set -Eeuo pipefail

BACKUP_ROOT="${XDG_STATE_HOME:-$HOME/.local/state}/zshell-uninstall"
STAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="$BACKUP_ROOT/$STAMP"
DRY_RUN=0

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=1 ;;
    -h|--help)
      cat <<'EOF'
Usage: ./uninstall.sh [--dry-run]

Moves zshell-managed configuration files into a timestamped backup:
  ~/.p10k.zsh, ~/.tmux.conf
  known zshell config files under ~/.config/{fastfetch,atuin,lazygit,zellij,bat}

Intentionally preserves:
  ~/.zshrc, ~/.zshenv, ~/.bashrc, ~/.bash_aliases
  ~/.config/y3kh/local.zsh, ~/.config/y3kh/ssh-hosts.txt
  ~/.oh-my-zsh, installed plugins, fonts, packages, and system binaries

This is a configuration cleanup, not an OS package remover.
EOF
      exit 0 ;;
    *) printf 'Unknown option: %s\n' "$arg" >&2; exit 2 ;;
  esac
done

move_to_backup() {
  local source="$1"
  [[ -e "$source" || -L "$source" ]] || return 0
  local relative destination
  relative="${source#"$HOME"/}"
  destination="$BACKUP_DIR/$relative"
  if (( DRY_RUN )); then
    printf '  would move %s -> %s\n' "$source" "$destination"
    return 0
  fi
  mkdir -p "$(dirname "$destination")"
  mv -- "$source" "$destination"
  printf '  backed up: %s\n' "$source"
}

function log() { printf '▸ %s\n' "$*"; }

log "Preparing safe zshell configuration cleanup"
if (( ! DRY_RUN )); then
  mkdir -p "$BACKUP_DIR"
fi

# Files installed directly into HOME by install.sh.
for path in \
  "$HOME/.p10k.zsh" \
  "$HOME/.tmux.conf" \
  "$HOME/.ohmyposhthemes"; do
  move_to_backup "$path"
done

# Back up only the known config files installed by this repository.
for path in \
  "$HOME/.config/fastfetch/config.jsonc" \
  "$HOME/.config/atuin/config.toml" \
  "$HOME/.config/lazygit/config.yml" \
  "$HOME/.config/lazygit/config.yaml" \
  "$HOME/.config/zellij/config.kdl"; do
  move_to_backup "$path"
done

# The installer copies theme files into these directories. Move only the
# repository's theme files, not user-created files or whole config folders.
for path in "$HOME"/.config/atuin/themes/*.toml "$HOME"/.config/bat/themes/*.tmTheme; do
  [[ -e "$path" ]] || continue
  move_to_backup "$path"
done

if (( DRY_RUN )); then
  printf '\nDry run only; no files were changed.\n'
else
  printf '\nSafe cleanup complete. Backups: %s\n' "$BACKUP_DIR"
  printf '%s\n' 'Your ~/.zshrc and personal aliases were not modified.'
  printf '%s\n' 'Packages, fonts, plugins, and system binaries were left installed.'
fi

