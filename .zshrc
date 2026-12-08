# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Load the Nix profile before looking for Home Manager's fish.
if [ -r /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
	. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
fi

# Launch fish for interactive prompts, not explicit -c commands.
if [[ -z ${ZSH_EXECUTION_STRING+x} && $SHLVL == [12] ]] \
	&& command -v fish >/dev/null \
	&& ps -p "$PPID" -o comm= | grep -qv 'fish'; then
	[[ -o login ]] && LOGIN_OPTION='--login' || LOGIN_OPTION=''
	exec fish $LOGIN_OPTION
fi

# Zsh-specific settings (only reached if fish isn't launched)
PS1='[%n@%m %1~]$ '
