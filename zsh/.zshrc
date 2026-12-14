# direnv: load the current .envrc before instant prompt, so its messages don't trip p10k's warning.
(( ${+commands[direnv]} )) && emulate zsh -c "$(direnv export zsh)"

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# direnv hook goes after instant prompt (p10k README).
(( ${+commands[direnv]} )) && emulate zsh -c "$(direnv hook zsh)"

# Path to your dotfiles.
export DOTFILES=$HOME/.dotfiles

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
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
HIST_STAMPS="%d/%b/%y"

# Would you like to use another custom folder than $ZSH/custom?
ZSH_CUSTOM=$DOTFILES/zsh

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# sudo: press Esc twice to put sudo in front of the current/last command.
# colored-man-pages: readable man pages.
plugins=(git sudo colored-man-pages)

# Extra completions (brew install zsh-completions). Must be on FPATH before omz runs compinit.
HOMEBREW_PREFIX="${HOMEBREW_PREFIX:-/opt/homebrew}"
FPATH="$HOMEBREW_PREFIX/share/zsh-completions:$FPATH"

source $ZSH/oh-my-zsh.sh

# Completion: arrow-key menu, case-insensitive, coloured like ls.
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*' group-name ''

# History: keep as much on disk as in memory.
HISTSIZE=50000
SAVEHIST=50000

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" 

# Grey inline suggestion from history, then from completions. → or End accepts, Alt/Opt+→ accepts one word.
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="/Users/horus/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)

# Powerlevel10k prompt (brew install powerlevel10k). Run `p10k configure` to restyle.
source $HOMEBREW_PREFIX/share/powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# fzf: Ctrl+R fuzzy history, Ctrl+T fuzzy file picker, Opt+C fuzzy cd. `**<Tab>` fuzzy-completes paths.
command -v fzf >/dev/null && source <(fzf --zsh)

# zoxide: `z foo` jumps to the most-used dir matching foo, `zi` picks one with fzf. Plain cd is untouched.
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# Open (or reattach to) a named tmux session on hp. Default: claude
# Uses mosh if it's installed, otherwise falls back to plain ssh.
hp_tmux() {
  if command -v mosh >/dev/null; then
    mosh hp_lap -- tmux new -A -s "${1:-claude}"
  else
    ssh -t hp_lap "tmux new -A -s ${1:-claude}"
  fi
}
# Force plain ssh (e.g. if UDP is blocked on some network)
hp_tmux_ssh() { ssh -t hp_lap "tmux new -A -s ${1:-claude}"; }
# List sessions running on hp (one-shot command, ssh is the right tool here)
hp_tmux_ls() { ssh hp_lap tmux ls; }
# Open an HP folder in VS Code on this Mac (Remote-SSH).
#   hpcode            → folder of the active pane in tmux session "claude"
#   hpcode -s work    → same, for session "work"
#   hpcode ~/Code/x   → that path
hpcode() {
  local session=claude dir
  [[ $1 == -s ]] && { session=$2; shift 2; }
  if [[ -n $1 ]]; then
    dir=$1
  else
    dir=$(ssh hp_lap "tmux display -p -t '$session' '#{pane_current_path}'") || return
  fi
  # Unquoted ~ is expanded by this Mac's shell to $HOME; map it to the HP's home.
  # Relative paths are taken from the HP's home.
  case $dir in
    "~"*)     dir="/home/abhisek${dir#\~}" ;;
    "$HOME"*) dir="/home/abhisek${dir#$HOME}" ;;
    /*)       ;;
    *)        dir="/home/abhisek/$dir" ;;
  esac
  code --remote ssh-remote+hp_lap "$dir"
}

# --- Keep these last, in this order (both plugins' docs require it) ---
# Colour the command line as you type: green = valid command, red = typo.
source $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
# Type part of a command, then ↑/↓ cycles only through history entries containing it.
source $HOMEBREW_PREFIX/share/zsh-history-substring-search/zsh-history-substring-search.zsh
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^[OA' history-substring-search-up
bindkey '^[OB' history-substring-search-down
