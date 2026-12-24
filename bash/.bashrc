#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# history
HISTSIZE=100000
HISTFILESIZE=100000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend

# aliases
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias rip='expac --timefmt='\''%Y-%m-%d %T'\'' '\''%l\t%n %v'\'' | sort | tail -200 | nl'

# exports
export LANG="en_US.UTF-8"
export LIBVIRT_DEFAULT_URI="qemu:///system"

# completions
[[ -f /usr/share/bash-completion/bash_completion ]] && source /usr/share/bash-completion/bash_completion

# prompt
command -v starship >/dev/null && eval "$(starship init bash)"

# line editor (suggestions, highlighting)
if [[ -f /usr/lib/libflyline.so ]]; then
  enable flyline 2>/dev/null || enable -f /usr/lib/libflyline.so flyline
  # flyline mouse capture: smart = clickable menus, disabled = no capture
  # (in smart mode, the terminal's Shift+drag selects text)
  flyline mouse --mode disabled
fi

