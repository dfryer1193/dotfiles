setopt NO_CASE_GLOB
setopt AUTO_CD
setopt EXTENDED_HISTORY
setopt SHARE_HISTORY
setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt INTERACTIVE_COMMENTS
setopt SH_WORD_SPLIT

bindkey -e
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word
bindkey "^[[1~" beginning-of-line
bindkey "^[[4~" end-of-line
bindkey "^[[3~" delete-char

autoload -Uz compinit && compinit

if [[ -e $HOME/.workrc ]] {
  source $HOME/.workrc
}

if [[ -e $HOME/.zsh_aliases ]] {
  source $HOME/.zsh_aliases
}

# gpg-agent: pinentry in this terminal, and SSH via the YubiKey auth subkey
export GPG_TTY=$(tty)
if command -v gpgconf >/dev/null; then
  export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)
  gpg-connect-agent updatestartuptty /bye >/dev/null 2>&1
fi

# Turn on tab completion
autoload -Uz compinit && compinit
# case insensitive path-completion 
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} l:|=* r:|=*' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} l:|=* r:|=*' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]} l:|=* r:|=*'
# partial completion suggestions
zstyle ':completion:*' list-suffixes zstyle ':completion:*' expand prefix suffix

# Set the window title
function precmd() { echo -ne "[\033]2;${PWD/#"$HOME"/~}\007]" }

# Git status courtesy of https://github.com/woefe/git-prompt.zsh
export ZSH_GIT_PROMPT_SHOW_STASH=1
source $HOME/.zsh/git-prompt.zsh/git-prompt.zsh
source $HOME/.zsh/git-prompt.zsh/examples/mine.zsh
PROMPT='%B%(?.%F{green}[%F{white}.%F{red}[)%b%~%B%(?.%F{green}].%F{red}])%F{white}%b$(gitprompt) '

if [[ -d "$HOME/.rc.d" ]]; then
  for rc_file in $HOME/.rc.d/*; do
    source $rc_file
  done
fi
