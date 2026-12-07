# zet keybinds in terminal terug naar emacs variant. NA ALLE VIM FUNCTIONS LATEN STAAN
bindkey -e

export EDITOR=nvim
export VISUAL=nvim

#for auto zsh-autosuggestions in zsh
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
source "$HOME/.cargo"
source <(fzf --zsh)

source ~/.config/zsh/functions.zsh
source ~/.config/zsh/aliases.zsh
source ~/.config/zsh/ytdlp.zsh
source ~/.config/zsh/git.sh

export PATH="$HOME/.local/bin:$PATH"
export PATH="$PATH:/opt/homebrew/bin/ffmpeg"
export PATH="/Applications/MacPorts/Emacs.app/Contents/MacOS:$PATH"
export PATH="$HOME/.config/emacs/bin:$PATH"
export PATH="$HOME/Library/Python/3.9/bin:$PATH"

# opencode
export PATH=/Users/m102334/.opencode/bin:$PATH

alias obidian="NVIM_APPNAME=obidian nvim"
alias nvif='nvim $(fzf)'

alias npak="NVIM_APPNAME=npak nvim"
alias nvip="NVIM_APPNAME=nvip nvim"

function nvims() {
  items=("default", "nvik", "npak")
  config=$(printf "%s\n" "${items[@]}" | fzf --prompt=" Neovim Config  " --height=~50% --layout=reverse --border --exit-0)
  if [[ -z $config ]]; then
    echo "Nothing selected"
    return 0
  elif [[ $config == "default" ]]; then
    config=""
  fi
  NVIM_APPNAME=$config nvim $@
}

function cl() {
    printf '\033[H\033[2J\033[3J'
    fastfetch
}

function brundle() {
  brew bundle --file ~/mac-dotfiles/brewfiles/brewfile
}

function stowr() {
  stow -v -t "$HOME"
}

function mkcd() {
  mkdir -p "$1" && cd "$1"
}

# maakt het snel wisselen van nvim's mogelijk
bindkey -s ^a "nvims\n"

# source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

alias nvik="NVIM_APPNAME='nvik' nvim"


# if command -v tmux &> /dev/null && [ -z "$TMUX" ]; then
#   tmux has-session -t home 2>/dev/null ||
#     tmux new-session -d -s home -c "$HOME"
#
#   tmux has-session -t btop 2>/dev/null ||
#     tmux new-session -d -s btop btop
#
#   tmux has-session -t spotify 2>/dev/null || {
#     tmux new-session -d -s spotify
#     tmux send-keys -t spotify "spotatui" Enter
#   }
#
#   tmux has-session -t notes 2>/dev/null ||
#     tmux new-session -d -s notes -c "$HOME/obidian" nvim home.md
#
#   tmux has-session -t dotfiles 2>/dev/null ||
#     tmux new-session -d -s dotfiles -c "$HOME/mac-dotfiles"
#
#   tmux has-session -t opencode 2>/dev/null ||
#     tmux new-session -d -s opencode -c "$HOME"
#
#   tmux has-session -t yazi 2>/dev/null ||   {
#     tmux new-session -d -s yazi -c "$HOME"
#     tmux send-keys -t yazi "y" Enter
#   }
#
#   tmux attach-session -t home
# fi


# Initialize and attach tmux
# if [[ -o interactive && -z "${TMUX:-}" && -t 0 ]]; then
#     if command -v tmux &>/dev/null; then
#         tmux-init home
#         tmux attach-session -t "=home"
#     fi
# fi

# Automatically start or attach to Herdr
if [[ -o interactive && -t 0 && -t 1 ]] &&
   [[ -z "$HERDR_ENV" && -z "$TMUX" && -z "$NO_HERDR" ]] &&
   command -v herdr >/dev/null 2>&1; then
    herdr
fi

fastfetch
