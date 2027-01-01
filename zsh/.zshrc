# path
typeset -U path PATH

# limits
ulimit -n 8192

# editor
export EDITOR=nvim
export VISUAL=nvim

# options
setopt interactive_comments

# history
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt share_history
setopt hist_ignore_dups

# completion
autoload -Uz compinit && compinit

# aliases
alias vim='nvim'
alias ls='eza --icons --group-directories-first'
alias ll='eza -la --icons --git --group-directories-first'
alias tree='eza --tree --icons --level=2'

# greeting
clear
echo
fastfetch
echo

# rust
export PATH="/opt/homebrew/opt/rustup/bin:$HOME/.cargo/bin:$PATH"

# fzf
export FZF_DEFAULT_OPTS=" \
  --color=fg:#cdcdcd,bg:#141415,hl:#f3be7c \
  --color=fg+:#aeaed1,bg+:#252530,hl+:#f3be7c \
  --color=border:#606079,header:#6e94b2,gutter:#141415 \
  --color=spinner:#7fa563,info:#f3be7c,pointer:#aeaed1 \
  --color=marker:#d8647e,prompt:#bb9dbd"

# init
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"
source <(fzf --zsh)

# plugins (keep last)
source "/opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "/opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
