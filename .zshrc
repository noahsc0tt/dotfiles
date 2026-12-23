# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

export LESS_TERMCAP_mb=$'\e[1;31m'
export LESS_TERMCAP_md=$'\e[1;31m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_so=$'\e[1;33;44m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_us=$'\e[4;1;32m'
export LESS_TERMCAP_mr=$'\e[7m'
export LESS_TERMCAP_mh=$'\e[2m'
export LESS_TERMCAP_ZN=$'\e[74m'
export LESS_TERMCAP_ZV=$'\e[75m'
export LESS_TERMCAP_ZO=$'\e[73m'
export LESS_TERMCAP_ZW=$'\e[75m'
export MANPAGER='less'
export EDITOR="env NO_AUTOSESSION=1 nvim"
export VISUAL="env NO_AUTOSESSION=1 nvim"
export BROWSER="open -a qutebrowser"

export MANCOLOR
export MANPAGER="less"

# export PATH="/opt/homebrew/opt:$PATH"
# export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
# export PATH="$(ruby -e 'puts Gem.bindir'):$PATH"
# export PATH="$HOMEBREW_PREFIX/opt/coreutils/libexec/gnubin:$PATH"

export PATH="/Library/TeX/texbin:$PATH"

export PATH="~/.local/bin:$PATH"

export PATH="~/.mint/bin:$PATH"

# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

CASE_SENSITIVE="false"

# Uncomment the following line to use hyphen-insensitive completion. _ and - will be interchangeable.
HYPHEN_INSENSITIVE="true"

zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# DISABLE_LS_COLORS="true"
export LS_COLORS="${LS_COLORS}:ow=01;34:tw=01;34"

DISABLE_AUTO_TITLE="true"

ENABLE_CORRECTION="false"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files under VCS as dirty.
# This makes repository status check for large repositories much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
HIST_STAMPS="dd.mm.yyyy"

# ZSH_CUSTOM=/path/to/new-custom-folder

plugins=(
    git-open
    forgit
    q
    # k
    # h
    git # is this really needed with gitfast?
    fzf-tab
    # web-search
    copybuffer # no clue
    zsh-autosuggestions
    fast-syntax-highlighting
    # history-substring-search
    alias-finder # not sure what this does
    # dirhistory
    gitfast
    gitignore # dont know
    copypath
    copyfile
    last-working-dir
    # command-not-found
    # sudo # need new keybinds
    zsh-vi-mode
)

PATH="$PATH:$FORGIT_INSTALL_DIR/bin"

#colorize
#safe-paste

# export MANPATH="/usr/local/man:$MANPATH"

# export LANG=en_US.UTF-8

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups 
setopt hist_find_no_dups
setopt pipefail


zstyle ':completion:*' menu no
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':fzf-tab:complete:*:*' fzf "--color --wrap --multi \
--bind 'focus:transform-header:file --brief {}' --highlight-line --info=inline-right --ansi --layout=reverse --border=none --preview-window noborder \
--bind 'alt-k:preview-up,\
alt-j:preview-down,\
alt-u:preview-half-page-up,\
alt-d:preview-half-page-down,\
alt-up:preview-top,\
alt-down:preview-bottom,\
alt-f:become(nvim {+})' \
--preview '
if [[ -d {} ]]; then
    lsd --color=always --group-directories-first -1 --literal --no-symlink {};
else
    batcat {};
fi
'"

# Remove duplicate entries in $fpath, preserving order
typeset -U fpath

zstyle ':completion:*' rehash false
autoload -Uz compinit
compinit -C # Cache omz setup stuff

autoload -U colors && colors

fpath+=${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions/src

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
# [ -f ~/.sk.zsh ] && source ~/.sk.zsh

# source <(cod init $$ zsh)

# source ~/.oh-my-zsh/custom/plugins/ok-bash/ok.sh


source $ZSH/oh-my-zsh.sh

eval "$(starship init zsh)"

eval "$(zoxide init zsh)"

eval "$(atuin init zsh)"

# eval "$(navi widget zsh)"

flip() {
  eval "$(thefuck --alias flip)"
  flip "$@"
}

# eval "$(/opt/homebrew/bin/brew shellenv)"

#autoload -U promptinit &&promtinit
#prompt fade red


# fnm (Node version manager) - must come before anything that calls node/npm
FNM_PATH="$HOME/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "$(fnm env --use-on-cd --shell zsh)"
fi

export NODE_PATH=$NODE_PATH:$(npm root -g)

export PATH="/Users/nscott/.bun/bin:$PATH"
export PATH="$HOME/.ghcup/bin:$PATH"
export PATH="$HOME/.cabal/bin:$PATH"

export PATH=$PATH:/usr/local/go
export PATH=$PATH:$HOME/go/bin
export PATH=$PATH:~/.cargo/bin

# # pyenv setup
# export PYENV_ROOT="$HOME/.pyenv"
# export PATH="$PYENV_ROOT/bin:$PATH"
# eval "$(pyenv init --path)"
# eval "$(pyenv init -)"
# eval "$(pyenv virtualenv-init -)"

export DOTNET_ROOT=/usr/local/share/dotnet
export PATH=$PATH:$DOTNET_ROOT

# test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

export COLORTERM=truecolor
export TERM=xterm-256color
# export GROFF_BINPATH="/opt/homebrew/opt/groff/bin"
export MANROFFOPT="-c"      # enable color
export GROFF_SGR=1          # force ANSI SGR color

export CLICOLOR_FORCE=1
export FORCE_COLOR=1

# export JAVA_HOME="/opt/homebrew/opt/openjdk"
# export PATH="$JAVA_HOME/bin:$PATH"

export XDG_CONFIG_HOME="$HOME/.config"

fpath+=~/.zfunc;

# Following line was automatically added by arttime installer
export MANPATH=~/.local/share/man:$MANPATH

# source ~/.aliasme/aliasme.sh

# source ~/.config/up/up.sh

# setopt nocorrect

function zvm_after_init() {
  zvm_bindkey viins '^H' backward-delete-word
}

if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi

# temp fix for bash: warning: setlocale: LC_ALL: cannot change locale (en_GB-u-hc-h23-u-ca-gregory-u-nu-latn): Invalid argument

# unset LC_ALL

# vm
export PATH=$PATH:/snap/bin
export PATH=$PATH:~/.local/bin
export PATH="$HOME/.dotnet:$PATH"
export DOTNET_ROOT="$HOME/.dotnet"
export PATH="$PATH:/home/noahscott/.dotnet/tools"
export MSBUILDTERMINALLOGGER=off

[ -f "/home/noahscott/.ghcup/env" ] && . "/home/noahscott/.ghcup/env" # ghcup-env

# Added by GitButler installer
eval "$(but completions zsh)"

# ~/.zshrc: mark commands for tuios run (OSC 133)
autoload -Uz add-zsh-hook
_tuios_osc133_precmd()  { local s=$?; print -n "\e]133;D;$s\a\e]133;A\a"; }
_tuios_osc133_preexec() { print -n "\e]133;C\a"; }
add-zsh-hook precmd _tuios_osc133_precmd
add-zsh-hook preexec _tuios_osc133_preexec
PS1+=$'%{\e]133;B\a%}'

# opencode
export PATH=/home/noahscott/.opencode/bin:$PATH
export PATH="$HOME/.npm-global/bin:$PATH"

# Pi
export PATH="/home/noahscott/.pi/agent/bin:$PATH"
# Use real path so npm --prefix doesn't see a symlink (avoids nested lockfile entries)
export PI_CODING_AGENT_DIR="$HOME/dotfiles/.pi/agent"
