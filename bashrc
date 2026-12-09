# ═══════════════════════════════════════════════════════════════════════

# Bash Configuration — Retro '82

# ══════════════════════════════════════════════════════════════════════
# ───────────────────────────────────────────────────────────────────────

# Interactive shell check

# ───────────────────────────────────────────────────────────────────────

[[ $- != *i* ]] && return

# ───────────────────────────────────────────────────────────────────────

# Locale

# ───────────────────────────────────────────────────────────────────────

export LANG=en_GB.UTF-8

# ───────────────────────────────────────────────────────────────────────

# Editor

# ───────────────────────────────────────────────────────────────────────

export EDITOR=nvim
export VISUAL=nvim

# ───────────────────────────────────────────────────────────────────────

# History

# ───────────────────────────────────────────────────────────────────────

export HISTFILE="$HOME/.histfile"
export HISTSIZE=100000
export HISTFILESIZE=200000

export HISTCONTROL=ignoreboth:erasedups
export HISTIGNORE="ls:ll:la:clear:exit"

shopt -s histappend
shopt -s cmdhist
shopt -s lithist

# ───────────────────────────────────────────────────────────────────────

# Vi Mode

# ───────────────────────────────────────────────────────────────────────

set -o vi

# ───────────────────────────────────────────────────────────────────────

# Bash Completion

# ───────────────────────────────────────────────────────────────────────

if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

# ───────────────────────────────────────────────────────────────────────

# Completion / Readline

# ───────────────────────────────────────────────────────────────────────

bind 'set completion-ignore-case on'
bind 'TAB:menu-complete'
bind '"\e[Z":menu-complete'

bind 'set show-all-if-ambiguous on'
bind 'set show-all-if-unmodified on'
bind 'set colored-stats on'
bind 'set blink-matching-paren on'
bind 'set menu-complete-display-prefix on'

# Don't show "(ins)" / "(cmd)" in the prompt

bind 'set show-mode-in-prompt off'

bind 'set keyseq-timeout 10'

# ───────────────────────────────────────────────────────────────────────

# Useful Shell Options

# ───────────────────────────────────────────────────────────────────────

shopt -s cdspell
shopt -s dirspell
shopt -s checkwinsize

# ───────────────────────────────────────────────────────────────────────

# Aliases

# ───────────────────────────────────────────────────────────────────────

alias obs='obsidian --ozone-platform=x11 &disown'
alias dsc='discord --ozone-platform=x11 &disown'
alias ll='ls -lah --color=auto'
alias la='ls -A --color=auto'
alias l='ls -CF --color=auto'
alias c='clear'

# ───────────────────────────────────────────────────────────────────────

# Retro '82 Prompt

# ───────────────────────────────────────────────────────────────────────
eval "$(starship init bash)"
export PATH="$HOME/.local/bin:$PATH"
