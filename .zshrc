# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
# Prompt is handled by starship (see end of file), so we skip loading an
# oh-my-zsh theme entirely; it would only be loaded then overridden.
ZSH_THEME=""

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# 'git' plugin only adds aliases we don't use; dropping it removes the bulk
# of the compdef calls done at startup. 'sudo' is the ESC-ESC feature, not
# an alias, and is essentially free.
plugins=(sudo)

# Skip the global insecure-directory audit (compaudit) done by compinit.
ZSH_DISABLE_COMPFIX="true"

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
source ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

export PATH="$HOME/.local/share/coursier/bin:$PATH"
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
export PATH="$PATH:${HOME}/.local/bin:${HOME}/bin"
export PATH="$PATH:/usr/local/go/bin"
export PATH="$PATH:${HOME}/go/bin"

alias _db='docker build -t "$(basename "$PWD" | tr "[:upper:]" "[:lower:]")" .'
alias _dr='docker run "$(basename "$PWD" | tr "[:upper:]" "[:lower:]")"'
alias _dri='docker run -it "$(basename "$PWD" | tr "[:upper:]" "[:lower:]")"'
alias _dris='docker run -it --entrypoint=sh "$(basename "$PWD" | tr "[:upper:]" "[:lower:]")"'
_tmux_name() {
  local name
  name=$(basename "$PWD")
  print -r -- "${name//[.:]/_}"
}
_tn() { tmux new-session -s "$(_tmux_name)" }
_ta() { tmux a -t "$(_tmux_name)" }
_tk() { tmux kill-session -t "$(_tmux_name)" }
alias ls='exa --icons --group-directories-first'
alias muttmail='mutt -f "$MAIL_CONNECTION"'
if grep -qi 'arch' /etc/os-release; then
  alias cat='bat --theme="Catppuccin Mocha"'
elif grep -qi 'debian' /etc/os-release; then
  alias cat='batcat --theme="Catppuccin Mocha"'
fi
alias vim='nvim'
alias zshrc='nvim ~/.zshrc'
alias sourcez='source ~/.zshrc'
alias rgf='rg --files | rg'
alias explorer='/mnt/c/Windows/explorer.exe'
cl() {
  cd "$@" && ls -a;
}
alias pipeline='wslview "https://gitlab.com/aqs3/$(git remote get-url origin | xargs basename -s .git)/-/pipelines?username=aklein_anaqua"'
eval "$(zoxide init zsh --cmd cd)"

export NVM_DIR="$HOME/.nvm"
# Lazy-load nvm: the real nvm.sh (and its auto-`nvm use`) is only sourced the
# first time we actually invoke nvm/node/npm/npx. This drops auto .nvmrc
# switching on shell open, but saves ~400ms per startup.
# The loader is inlined in each wrapper rather than kept in a shared helper:
# tools that snapshot the shell (Claude Code) restore these functions without
# the helper, and the wrapper then recursed into itself until FUNCNEST.
for _cmd in nvm node npm npx; do
  eval "${_cmd}() {
  unset -f nvm node npm npx 2>/dev/null
  [ -s \"\$NVM_DIR/nvm.sh\" ] && \\. \"\$NVM_DIR/nvm.sh\"
  [ -s \"\$NVM_DIR/bash_completion\" ] && \\. \"\$NVM_DIR/bash_completion\"
  ${_cmd} \"\$@\"
}"
done
unset _cmd
# Put the default node version's bin on PATH now, without sourcing nvm.sh, so
# globally-installed CLIs (openapi-generator-cli, prettier, ...) resolve in a
# fresh shell. Full nvm still lazy-loads on first nvm/node/npm/npx call.
if [ -d "$NVM_DIR/versions/node" ]; then
  _nvm_def="$(cat "$NVM_DIR/alias/default" 2>/dev/null)"
  _nvm_ver=""
  case "$_nvm_def" in
    v[0-9]*) [ -d "$NVM_DIR/versions/node/$_nvm_def" ] && _nvm_ver="$_nvm_def" ;;
    lts/*)   _nvm_ver="$(cat "$NVM_DIR/alias/$_nvm_def" 2>/dev/null)" ;;
  esac
  if [ -z "$_nvm_ver" ]; then          # stable / node / unresolved -> newest
    _nvm_bins=("$NVM_DIR"/versions/node/*/bin(Nn))
    (( ${#_nvm_bins} )) && _nvm_ver="${${_nvm_bins[-1]:h}:t}"
  fi
  [ -n "$_nvm_ver" ] && [ -d "$NVM_DIR/versions/node/$_nvm_ver/bin" ] && \
    export PATH="$NVM_DIR/versions/node/$_nvm_ver/bin:$PATH"
  unset _nvm_def _nvm_ver _nvm_bins
fi
eval "$(starship init zsh)"
export STARSHIP_CONFIG=~/.config/starship.toml

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

# pnpm
export PNPM_HOME="/home/aklein/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^x^e' edit-command-line

alias -s md="cat"
alias -s png="xdg-open"
alias -s go="$EDITOR"
alias -s json="jless"
alias unitTest="/usr/bin/php vendor/phpunit/phpunit/phpunit --configuration phpunit.xml"

# Report command status (running/ok/fail) to tmux for the window tabs
if [[ -n $TMUX ]]; then
  _tmux_cmd_status() { tmux set-option -pt "$TMUX_PANE" @cmd_status "$1" 2>/dev/null }
  _tmux_cmd_preexec() { _tmux_cmd_ran=1; _tmux_cmd_status running }
  _tmux_cmd_precmd() {
    local rc=$?
    [[ -z $_tmux_cmd_ran ]] && return
    unset _tmux_cmd_ran
    if (( rc == 0 || rc == 130 )); then _tmux_cmd_status ok; else _tmux_cmd_status fail; fi
  }
  autoload -Uz add-zsh-hook
  add-zsh-hook preexec _tmux_cmd_preexec
  add-zsh-hook precmd _tmux_cmd_precmd
fi

autoload -Uz add-zle-hook-widget
typeset -g _hist_preview_shown=0
_hist_preview() {
  if [[ $BUFFER != *'!'* ]]; then
    (( _hist_preview_shown )) && { zle -M ''; _hist_preview_shown=0 }
    return
  fi
  local ob=$BUFFER oc=$CURSOR
  zle .expand-history 2>/dev/null
  local expanded=$BUFFER
  BUFFER=$ob CURSOR=$oc
  if [[ $expanded != $ob ]]; then
    zle -M "↳ $expanded"
    _hist_preview_shown=1
  elif (( _hist_preview_shown )); then
    zle -M ''
    _hist_preview_shown=0
  fi
}
add-zle-hook-widget line-pre-redraw _hist_preview
