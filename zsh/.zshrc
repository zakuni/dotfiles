



# Q pre block. Keep at the top of this file.
#
# Executes commands at the start of an interactive session.
#
# Authors:
#   Sorin Ionescu <sorin.ionescu@gmail.com>
#

# Source Prezto.
# if [[ -s "${ZDOTDIR:-$HOME}/.zprezto/init.zsh" ]]; then
#   if [[ -z "${CLAUDECODE}" ]]; then
#     source "${ZDOTDIR:-$HOME}/.zprezto/init.zsh"
#   fi
# fi
# Customize to your needs...

export LANG=ja_JP.UTF-8

setopt correct

export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin

alias emacs='/Applications/Emacs.app/Contents/MacOS/Emacs -nw'

# added by travis gem
[ ! -s /Users/zakuni/.travis/travis.sh ] || source /Users/zakuni/.travis/travis.sh

export PATH="/usr/local/opt/mysql-client@5.7/bin:$PATH"


[[ -f "$HOME/fig-export/dotfiles/dotfile.zsh" ]] && builtin source "$HOME/fig-export/dotfiles/dotfile.zsh"

# Q post block. Keep at the bottom of this file.
eval "$(zoxide init zsh)"
# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)

eval
EAS_AC_ZSH_SETUP_PATH=/Users/zakuni/Library/Caches/eas-cli/autocomplete/zsh_setup && test -f $EAS_AC_ZSH_SETUP_PATH && source $EAS_AC_ZSH_SETUP_PATH; # eas autocomplete setup

[[ "$TERM_PROGRAM" == "vscode" ]] && . "$(code --locate-shell-integration-path zsh)"
[[ "$TERM_PROGRAM" == "vscode" ]] && . "$(code-insiders --locate-shell-integration-path zsh)"


[[ "$TERM_PROGRAM" == "kiro" ]] && . "$(kiro --locate-shell-integration-path zsh)"

# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/zakuni/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions# Added by Antigravity
export PATH="/Users/zakuni/.antigravity/antigravity/bin:$PATH"


eval "$(mise activate zsh)"


export PATH="/opt/homebrew/opt/mysql-client/bin:$PATH"


export PATH="$PATH:$HOME/butler-app"
