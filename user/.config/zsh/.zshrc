# History
HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=1000
SAVEHIST=1000
setopt {APPEND_HISTORY,SHARE_HISTORY,HIST_{IGNORE_DUPS,IGNORE_SPACE,EXPIRE_DUPS_FIRST,FIND_NO_DUPS}}

# Zoxide
eval "$(zoxide init zsh)"

# Prefs
setopt {AUTOCD,NOBEEP,NUMERIC_GLOB_SORT}

# Completions
autoload -Uz compinit
compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Fuzzy find
if [[ -f /usr/share/fzf/key-bindings.zsh ]]; then
	source /usr/share/fzf/key-bindings.zsh
	source /usr/share/fzf/completion.zsh
fi

# Modules
source "$ZDOTDIR/fzf.zsh"
source "$ZDOTDIR/aliases.zsh"
source "$ZDOTDIR/bindings.zsh"
source "$ZDOTDIR/plugins.zsh"
source "$ZDOTDIR/prompt.zsh"

# If launched from windows root just go home
if [[ ${$(pwd):l} == $_C"/windows/system32" ]]; then
	cd ~
fi

export PATH="$HOME/.cargo/bin:$PATH"

# Window title
echo -ne "\033]0;Hacking to the Gate\a"
