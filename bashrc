# /etc/skel/.bashrc
#
# This file is sourced by all *interactive* bash shells on startup,
# including some apparently interactive shells such as scp and rcp
# that can't tolerate any output.  So make sure this doesn't display
# anything or bad things will happen !


# Test for an interactive shell.  There is no need to set anything
# past this point for scp and rcp, and it's important to refrain from
# outputting anything in those cases.
if [[ $- != *i* ]] ; then
	# Shell is non-interactive.  Be done now!
	return
fi

# Put your fun stuff here.
if [[ -f "$HOME/.cache/wal/sequences" ]]; then
    (cat $HOME/.cache/wal/sequences)
fi

# set alias
alias less='less --use-color --no-init'
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# eval command if that command exit
if hash thefuck 2>/dev/null; then
	eval "$(thefuck --alias)"
fi

# Assign GPG_TTY everytimes terminal open
export GPG_TTY=$(tty)

if hash nyaofetch 2>/dev/null; then
	nyaofetch
fi

# Useful function
powerdown(){
	for i in {0..60}; do
		echo "powerdown in $(( 60 - i ))"
		sleep 1
	done

	loginctl poweroff
}
