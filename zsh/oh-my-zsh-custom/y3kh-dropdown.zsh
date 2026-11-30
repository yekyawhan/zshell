# ============================================================================
#  y3kh — zsh completion "dropdown" + colours  (Aylin, 2026-11-11)
#  Sourced automatically by oh-my-zsh (custom/*.zsh), i.e. AFTER the plugins,
#  so these zstyles override everything else.
# ============================================================================

# --- colours for the completion list come from LS_COLORS --------------------
if (( $+commands[dircolors] )); then
  eval "$(dircolors -b)"
fi
export LS_COLORS

# --- the menu itself: appears while typing, arrow keys + TAB to walk it -----
# NOTE (learned the hard way): do NOT override ':completion:*' menu/completer/
# matcher-list here — zsh-autocomplete sets those itself, and overriding them
# stops it from drawing its list entirely (no dropdown at all).
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' group-name ''

# group headers: KEEP THEM PLAIN.
# zsh does not prompt-expand the `format` style in every listing path, and
# Keep descriptions plain text for consistent rendering in the completion list.
zstyle ':completion:*:descriptions' format '%d'
zstyle ':completion:*:messages'     format '%d'

# smart matching / typo tolerance

# directory / process / ssh niceties

# speed: cache the completion dump

# --- keys / options (what makes it feel like the "youtuber" setup) ---------
setopt AUTO_MENU AUTO_LIST COMPLETE_IN_WORD ALWAYS_TO_END
setopt NO_FLOW_CONTROL                  # ^S / ^Q usable again
setopt HIST_FCNTL_LOCK
bindkey '^[[Z' reverse-menu-complete    # shift-TAB walks the menu backwards

# fish-style inline suggestion colour (must be set before the plugin defaults
# are used; harmless when the plugin is already loaded)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7086'

# ============================================================================
#  oh-my-posh themes — a curated set (~/.ohmyposhthemes) + oh-my-posh built-ins
# ============================================================================
export POSH_THEMES_PATH="${POSH_THEMES_PATH:-$HOME/.ohmyposhthemes}"

# theme            -> switch the prompt for this shell
# theme-list       -> show what is available
theme() {
  local name="${1%.omp.json}"
  if [[ -z "$name" ]]; then
    print -P "%F{cyan}available themes:%f"
    ls -1 "$HOME/.ohmyposhthemes" | sed 's/\.omp\.json$//' | paste -sd' ' -
    return 0
  fi
  local f="$HOME/.ohmyposhthemes/$name.omp.json"
  if [[ -f "$f" ]]; then
    eval "$(oh-my-posh init zsh --config "$f")"
    print -P "%F{green}prompt theme → $name%f"
  else
    print -P "%F{red}no such theme: $name%f"
    theme
  fi
}
alias theme-list='ls -1 ~/.ohmyposhthemes | sed "s/\.omp\.json$//"'
alias theme-show='oh-my-posh print primary --config'

# quick presets for the three classic themes
alias theme-atomic='eval "$(oh-my-posh init zsh --config ~/.ohmyposhthemes/atomic.omp.json)"'
alias theme-tokyo='eval "$(oh-my-posh init zsh --config ~/.ohmyposhthemes/tokyo.omp.json)"'
alias theme-jandedobbeleer='eval "$(oh-my-posh init zsh --config ~/.ohmyposhthemes/jandedobbeleer.omp.json)"'
# ============================================================================
#  Input safety: keep ZLE's native self-insert widget intact.
#  Calling list-choices from self-insert can interfere with BUFFER/cursor
#  updates and cause duplicated or dropped characters while typing.
#  zsh-autocomplete owns live completion; zsh-autosuggestions provides inline
#  history suggestions. No custom ZLE self-insert wrapper is installed.
# ============================================================================
setopt AUTO_LIST LIST_PACKED
unsetopt LIST_BEEP
