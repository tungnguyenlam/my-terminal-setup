# Homebrew Cask options
export HOMEBREW_CASK_OPTS="--appdir=~/Applications --fontdir=~/Library/Fonts"

alias svba='source .venv/bin/activate'
alias z='zoxide'

# Initialize Zsh's built-in autocompletion system first
# This ensures completions are ready before other plugins are loaded
if type brew &>/dev/null; then
    FPATH=$(brew --prefix)/share/zsh-completions:$FPATH

    autoload -Uz compinit
    compinit
fi

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/Volumes/HP_P900/Users/tungnguyen/miniforge3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/Volumes/HP_P900/Users/tungnguyen/miniforge3/etc/profile.d/conda.sh" ]; then
        . "/Volumes/HP_P900/Users/tungnguyen/miniforge3/etc/profile.d/conda.sh"
    else
        export PATH="/Volumes/HP_P900/Users/tungnguyen/miniforge3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<


# >>> mamba initialize >>>
# !! Contents within this block are managed by 'mamba shell init' !!
export MAMBA_EXE='/Volumes/HP_P900/Users/tungnguyen/miniforge3/bin/mamba';
export MAMBA_ROOT_PREFIX='/Volumes/HP_P900/Users/tungnguyen/miniforge3';
__mamba_setup="$("$MAMBA_EXE" shell hook --shell zsh --root-prefix "$MAMBA_ROOT_PREFIX" 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__mamba_setup"
else
    alias mamba="$MAMBA_EXE"  # Fallback on help from mamba activate
fi
unset __mamba_setup
# <<< mamba initialize <<<

# --- Load Zsh Plugins ---
# The order here is important

source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-autopair/autopair.zsh
source /opt/homebrew/share/zsh-you-should-use/you-should-use.plugin.zsh
source /opt/homebrew/share/zsh-navigation-tools/zsh-navigation-tools.plugin.zsh

# --- CORRECT ---
autoload -U history_enquire
zle -N history_enquire
bindkey '^R' history_enquire

# Load Syntax Highlighting LAST for best results with other plugins
source /opt/homebrew/share/zsh-f-sy-h/F-Sy-H.plugin.zsh

eval "$(starship init zsh)"