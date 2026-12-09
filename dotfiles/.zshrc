# --- OH MY ZSH ------------------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"

# Starship draws the prompt when installed; fall back to a built-in theme.
if command -v starship >/dev/null 2>&1; then
  ZSH_THEME=""
else
  ZSH_THEME="robbyrussell"
fi

# Custom plugins live in $ZSH/custom/plugins (see lib/shell_setup.sh).
# zsh-syntax-highlighting must stay last.
plugins=(
  git
  docker
  gh
  zsh-autosuggestions
  zsh-history-substring-search
  zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# --- PATH (no duplicates; Homebrew is set up in ~/.zprofile) --------------
typeset -U path PATH
path=(
  "$HOME/bin"
  "$HOME/.local/bin"
  "$HOME/.bun/bin"
  "$HOME/.cargo/bin"
  "${HOMEBREW_PREFIX:-/opt/homebrew}/opt/rustup/bin"
  $path
)

# --- ENVIRONMENT ----------------------------------------------------------
export EDITOR=nvim
export VISUAL=nvim
export PAGER=less

# --- HISTORY --------------------------------------------------------------
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS HIST_IGNORE_SPACE SHARE_HISTORY INC_APPEND_HISTORY # a leading space keeps a command out of history

bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^[OA' history-substring-search-up
bindkey '^[OB' history-substring-search-down

# --- ALIASES --------------------------------------------------------------
alias ls='eza --group-directories-first --icons=auto'
alias l='eza -1ahl --git'
alias ll='eza -lah --git'
alias lt='eza --tree --level=2'
alias cat='bat --paging=never'
alias fzfp="fzf --height 40% --preview 'bat --style=numbers --color=always --line-range :500 {}'"
alias p='pnpm'
alias lg='lazygit'
alias v='nvim'
alias dc='docker compose'
alias reload='exec zsh'
alias devcloud-curl='curl --cacert ~/.certs/LinodeDevCloudRoot-G1.crt' # devcloud-curl -XGET https://api.devcloud.linode.com/v4/regions | jq "."

# --- FUNCTIONS ------------------------------------------------------------
# What is listening on a port? port 3000 -> kill the PID if EADDRINUSE
port() { lsof -nP -iTCP:"${1:?usage: port <number>}" -sTCP:LISTEN; }

# --- TOOLS (guarded so a missing tool never breaks the shell) -------------
if command -v fzf >/dev/null 2>&1; then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
  export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'
  source <(fzf --zsh) # Ctrl-R history, Ctrl-T files, Alt-C cd
fi
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)" # z <dir>, zi
command -v direnv >/dev/null 2>&1 && eval "$(direnv hook zsh)" # per-project .envrc
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"
command -v fnm >/dev/null 2>&1 && eval "$(fnm env --use-on-cd --shell zsh)"

command -v uv >/dev/null 2>&1 && eval "$(uv generate-shell-completion zsh)"

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# Rust: readable panics; sccache as compiler cache when available
export RUST_BACKTRACE=1
command -v sccache >/dev/null 2>&1 && export RUSTC_WRAPPER=sccache

# --- MACHINE-LOCAL (never committed) --------------------------------------
# ~/.secrets.zsh: tokens/passwords (chmod 600), e.g. Artifactory, Corepack, NODE_EXTRA_CA_CERTS.
# ~/.zshrc.local: anything else specific to this machine.
[ -f "$HOME/.secrets.zsh" ] && source "$HOME/.secrets.zsh"
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
