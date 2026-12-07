# /etc/skel/.bash_profile

# This file is sourced by bash for login shells.  The following line
# runs your .bashrc and is recommended by the bash info pages.
if [[ -f ~/.bashrc ]] ; then
	. ~/.bashrc
fi

# Configure environment variable
export LESS="--no-init $LESS"

# Set xdg runtime dir
if test -z "$XDG_RUNTIME_DIR"; then
	export $XDG_RUNTIME_DIR=$(mktemp -d /tmp/$(id -u)-runtime-dir.XXX)
fi

# Set bin path from user directory
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
	export PATH="$HOME/.local/bin:$HOME/.local/sbin:$PATH"
fi

# Add podman as container manager
if [ -z "$DBX_CONTAINER_MANAGER" ]; then
	export DBX_CONTAINER_MANAGER=podman
fi

# Set texmf home path
if [ -z "$TEXMFPATH" ]; then
	export TEXMFPATH="$HOME/.local/share/texmf"
fi

# Clear screen
clear

# Fetch system info
if hash nyaofetch 2>/dev/null; then
	nyaofetch
else
	fastfetch
fi

