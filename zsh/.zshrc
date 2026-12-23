# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
setopt autocd beep extendedglob nomatch notify
# End of lines configured by zsh-newuser-install

# If you come from bash you might have to change your $PATH.
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Completion and vi mode: Oh My Zsh when installed, bare compinit otherwise.
# Vi mode is set before plugins and compinit so their keys land in viins.
if [[ -f "$HOME/.oh-my-zsh/oh-my-zsh.sh" ]]; then
    export ZSH="$HOME/.oh-my-zsh"
    ZSH_THEME="ys"
    plugins=(
        vi-mode
        git
        charm
        fzf
        pyenv
        python
        ssh
        ssh-agent
        zsh-interactive-cd
    )
    source "$ZSH/oh-my-zsh.sh"
else
    bindkey -v
    autoload -Uz compinit
    compinit
fi

# Case-insensitive completion; - and _ stay distinct.
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}'

# User configuration
export EDITOR=nvim

alias vim="nvim"
alias e="$EDITOR"
alias ls="eza -alhmu --group-directories-first --total-size --git --git-repos"
# yay: pin builds to Arch's Python so AUR scripts using `env python3`
# get the setuptools distutils shim instead of the pyenv interpreter
alias yaysuy="PYENV_VERSION=system yay -Suy"
alias yays="PYENV_VERSION=system yay -S"
alias yayss="yay -Ss"
alias yayqi="yay -Qi"
alias yayrns="yay -Rns"
alias yaysc="yay -Sc"
alias dots="just --justfile ~/.dotfiles/justfile --working-directory ~/.dotfiles"
alias news="arch-update -n"

# Pyenv setup
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
if command -v pyenv >/dev/null 2>&1; then
    eval "$(pyenv init - zsh)"
    eval "$(pyenv virtualenv-init -)"
fi

# Man formating
export MANROFFOPT="-c"
export MANPAGER="less -R --use-color -Dd+r -Du+b"

# Fix profile sourcing
# Fix for unreliable profile sourcing, eg. switching to a second TTY
if [[ -z "$PROFILE_SOURCED" && -f ~/.zprofile ]]; then
    source ~/.zprofile
fi

# starship
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"

[[ -f /usr/share/nvm/init-nvm.sh ]] && source /usr/share/nvm/init-nvm.sh
