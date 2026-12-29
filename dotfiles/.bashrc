#!/bin/bash
#######################################################
# ~/.bashrc - settings for interactive bash shells
#
# inspiration: 
# https://dotfiles.github.io/ 
# https://ohmyposh.dev/docs/themes
#
# CONTENTS
#    1. Startup checks       skip non-interactive shells, load system files
#    2. History              how commands are remembered
#    3. Shell behaviour      bash options and tab completion
#    4. Editor and colours   default editor, ls / grep / man colours
#    5. Machine aliases      shortcuts specific to this computer
#    6. General aliases      everyday command shortcuts
#    7. Editing functions    edit, sedit
#    8. File functions       extract, bak, cpp, ftext, cpg, mvg, mkdirg, up
#    9. System functions     distribution, ver, install_bashrc_support
#   10. Network functions    netinfo, whatsmyip, ipview
#   11. Server functions     apachelog, apacheconfig, phpconfig, mysqlconfig
#   12. Text functions       rot13, trim
#   13. Prompt               two styles: "git" and "detailed"
#   14. Optional tools       fzf and zoxide, only if installed
#
# After editing:  bash -n ~/.bashrc    (checks the syntax)
#                 source ~/.bashrc     (loads the changes)
#######################################################


#######################################################
# 1. STARTUP CHECKS
# Decides whether this file should run at all, then loads
# the settings supplied by your Linux distribution.
#######################################################

# Stop here if the shell is not interactive. Tools such as scp and rsync can
# fail if this file prints text or changes terminal settings.
[[ $- != *i* ]] && return

# Load the system-wide settings (Fedora / RHEL style systems)
if [ -f /etc/bashrc ]; then
	. /etc/bashrc
fi

# Load programmable completion, so Tab completes options, packages, hosts, etc.
if [ -f /usr/share/bash-completion/bash_completion ]; then
	. /usr/share/bash-completion/bash_completion
elif [ -f /etc/bash_completion ]; then
	. /etc/bash_completion
fi


#######################################################
# 2. HISTORY
# Controls how many commands are remembered and how.
# Search it with Ctrl-R, or with: h WORD
#######################################################

# Commands kept in memory per session, and lines kept in ~/.bash_history
export HISTSIZE=10000
export HISTFILESIZE=20000

# Show the date and time next to each entry in "history"
export HISTTIMEFORMAT='%F %T  '

# Skip duplicates, and skip any command typed with a leading space
export HISTCONTROL=erasedups:ignoredups:ignorespace

# Add to the history file instead of overwriting it when a shell closes.
# (Section 13 also saves after every command.)
shopt -s histappend

# Store a multi-line command as a single history entry
shopt -s cmdhist


#######################################################
# 3. SHELL BEHAVIOUR
# Bash options and keyboard / tab-completion settings.
#######################################################

shopt -s checkwinsize  # Update LINES and COLUMNS after the window is resized
shopt -s autocd        # Type a folder name on its own to enter it
shopt -s cdspell       # Correct small typos in cd
shopt -s globstar      # Let ** match folders recursively, e.g. ls **/*.txt

# Free up Ctrl-S (normally "freeze the terminal") for forward history search
[[ -t 0 ]] && stty -ixon

# Readline settings. "bind" is used so a separate ~/.inputrc isn't needed.
bind "set bell-style visible"         # Flash instead of beeping
bind "set completion-ignore-case on"  # Tab completion ignores upper/lower case
bind "set show-all-if-ambiguous on"   # List matches after one Tab, not two


#######################################################
# 4. EDITOR AND COLOURS
# Default text editor, and colours for ls, grep and man.
#######################################################

# Editor used by programs such as git, crontab and visudo
export EDITOR=nano
export VISUAL=nano

# Send the editor names to the edit / sedit functions in section 7
alias pico='edit'
alias spico='sedit'
alias nano='edit'
alias snano='sedit'

# Colours for ls, by file type and extension
export CLICOLOR=1
export LS_COLORS='no=00:fi=00:di=00;34:ln=01;36:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:ex=01;32:*.tar=01;31:*.tgz=01;31:*.arj=01;31:*.taz=01;31:*.lzh=01;31:*.zip=01;31:*.z=01;31:*.Z=01;31:*.gz=01;31:*.bz2=01;31:*.xz=01;31:*.zst=01;31:*.7z=01;31:*.deb=01;31:*.rpm=01;31:*.jar=01;31:*.jpg=01;35:*.jpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.avi=01;35:*.fli=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.ogg=01;35:*.mp3=01;35:*.wav=01;35:*.xml=00;31:'

# Highlight matches in grep
alias grep='grep --color=auto'

# Colours for man pages, which are displayed with less
export GROFF_NO_SGR=1                       # Needed by newer versions of groff
export LESS_TERMCAP_mb=$'\E[01;31m'         # Start blinking
export LESS_TERMCAP_md=$'\E[01;31m'         # Start bold (headings)
export LESS_TERMCAP_me=$'\E[0m'             # End bold / blinking
export LESS_TERMCAP_so=$'\E[01;44;33m'      # Start highlight (search, status bar)
export LESS_TERMCAP_se=$'\E[0m'             # End highlight
export LESS_TERMCAP_us=$'\E[01;32m'         # Start underline (options)
export LESS_TERMCAP_ue=$'\E[0m'             # End underline


#######################################################
# 5. MACHINE SPECIFIC ALIASES
# Shortcuts that only make sense on this computer.
# Add your own here.
#######################################################

# SSH shortcut template: remove the # and fill in your details
# alias SERVERNAME='ssh YOURWEBSITE.com -l USERNAME -p PORTNUMBERHERE'

# Jump to the web server's document folder
alias web='cd /var/www/html'

# Reminder: how to mount and unmount an ISO file (as root)
# mount -o loop /home/NAMEOFISO.iso /home/ISOMOUNTDIR/
# umount /home/ISOMOUNTDIR/


#######################################################
# 6. GENERAL ALIASES
# Short names for everyday commands.
# To run the original command once, put a \ in front: \ls
#######################################################

# --- This file ---
alias ebrc='edit ~/.bashrc'      # Edit this file
alias rbrc='source ~/.bashrc'    # Reload this file

# Show your own help file if you have one, otherwise show this file
function hlp {
	if [ -f ~/.bashrc_help ]; then
		less ~/.bashrc_help
	else
		less ~/.bashrc
	fi
}

# --- Notifications and date ---
# Desktop pop-up when a long command finishes. Usage: sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'
alias da='date "+%Y-%m-%d %A %T %Z"'

# --- Safer or more useful defaults ---
alias cp='cp -i'                 # Ask before overwriting
alias mv='mv -i'                 # Ask before overwriting
alias rm='rm -iv'                # Ask before deleting, and show what was deleted
alias mkdir='mkdir -p'           # Create parent folders as needed
alias ps='ps auxf'               # All processes, as a tree
alias ping='ping -c 10'          # Stop after 10 pings
alias less='less -R'             # Show colours in less
alias cls='clear'
alias apt-get='sudo apt-get'
alias multitail='multitail --no-repeat -c'
alias freshclam='sudo freshclam' # Update ClamAV virus definitions
alias vi='vim'
alias svi='sudo vi'
alias vis='vim "+set si"'        # vim with smart indenting

# --- Moving between folders ---
alias home='cd ~'
alias cd..='cd ..'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias bd='cd "$OLDPWD"'          # Back to the previous folder

# --- Deleting folders ---
# CAREFUL: deletes a folder and everything in it WITHOUT asking
alias rmd='/bin/rm --recursive --force --verbose '

# --- Listing files ---
alias ls='ls -aFh --color=always' # Colours, hidden files, type symbols
alias la='ls -Alh'               # Show hidden files
alias lx='ls -lXBh'              # Sort by extension
alias lk='ls -lSrh'              # Sort by size
alias lc='ls -lcrh'              # Sort by change time
alias lu='ls -lurh'              # Sort by access time
alias lr='ls -lRh'               # Include subfolders
alias lt='ls -ltrh'              # Sort by date
alias lm='ls -alh | more'        # One page at a time
alias lw='ls -xAh'               # Wide format
alias ll='ls -Fls'               # Long format
alias labc='ls -lap'             # Alphabetical
alias lf="ls -l | grep -v '^d'"  # Files only
alias ldir="ls -l | grep '^d'"   # Folders only

# --- Permissions ---
# 644 and 755 also apply to everything inside a folder. Note that 644 on a
# folder removes the permission needed to open it, so use it on files.
alias mx='chmod a+x'             # Make a file executable
alias 644='chmod -R 644'
alias 755='chmod -R 755'

# --- Searching ---
alias h='history | grep '        # Search history.              Usage: h ssh
alias p='command ps aux | grep ' # Search running processes.    Usage: p nginx
alias f='find . | grep '         # Search file names below here. Usage: f report
alias checkcommand='type -t'     # Is it an alias, function, file or builtin?

# Count the files, links and folders below the current folder
alias countfiles="for t in files links directories; do echo \`find . -type \${t:0:1} | wc -l\` \$t; done 2> /dev/null"

# --- System status ---
alias topcpu='/bin/ps -eo pcpu,pid,user,args | sort -k 1 -n -r | head -10' # Top 10 CPU users
alias openports='sudo ss -tulpn' # Listening ports and the programs using them

# View all text logs in /var/log as they update
alias logs="sudo find /var/log -type f -exec file {} \; | grep 'text' | cut -d' ' -f1 | sed -e's/:$//g' | grep -v '[0-9]$' | xargs tail -f"

# --- Restarting ---
alias rebootsafe='sudo shutdown -r now'
alias rebootforce='sudo shutdown -r -n now'

# --- Disk space ---
alias diskspace='du -S | sort -n -r | more'  # Largest folders first
alias folders='du -h --max-depth=1'          # Size of each folder here
alias folderssort='find . -maxdepth 1 -type d -print0 | xargs -0 du -sk | sort -rn'
alias mountedinfo='df -hT'                   # Free space on each drive
alias tree='tree -CAhF --dirsfirst'          # Folder tree, with sizes
alias treed='tree -CAFd'                     # Folder tree, folders only

# --- Archives ---
# Create: mktar NAME.tar FOLDER      Unpack: untar NAME.tar
# (The extract function in section 8 unpacks any type.)
alias mktar='tar -cvf'
alias mkbz2='tar -cvjf'
alias mkgz='tar -cvzf'
alias untar='tar -xvf'
alias unbz2='tar -xvjf'
alias ungz='tar -xvzf'

# --- Checksums ---
alias sha1='openssl sha1'
alias sha256='openssl sha256'    # Preferred over SHA1 for checking downloads


#######################################################
# 7. EDITING FUNCTIONS
# Open files in the best editor that is installed.
# "command" is needed because nano and pico are aliases for
# edit; without it, edit would call itself forever.
#######################################################

# Edit a file. Usage: edit FILE
function edit {
	if type -P jpico >/dev/null; then
		# JOE text editor: https://joe-editor.sourceforge.io/
		command jpico -nonotice -linums -nobackups "$@"
	elif type -P nano >/dev/null; then
		command nano -c "$@"
	elif type -P pico >/dev/null; then
		command pico "$@"
	else
		command vim "$@"
	fi
}

# Edit a file as root. Usage: sedit FILE
function sedit {
	if type -P jpico >/dev/null; then
		sudo jpico -nonotice -linums -nobackups "$@"
	elif type -P nano >/dev/null; then
		sudo nano -c "$@"
	elif type -P pico >/dev/null; then
		sudo pico "$@"
	else
		sudo vim "$@"
	fi
}


#######################################################
# 8. FILE AND FOLDER FUNCTIONS
# Unpacking, backing up, copying, searching and moving around.
#######################################################

# Unpack one or more archives of any common type. Usage: extract FILE...
function extract {
	local archive
	for archive in "$@"; do
		if [ -f "$archive" ]; then
			case "$archive" in
				*.tar.bz2|*.tbz2) tar xvjf "$archive"       ;;
				*.tar.gz|*.tgz)   tar xvzf "$archive"       ;;
				*.tar.xz|*.txz)   tar xvJf "$archive"       ;;
				*.tar.zst)        tar --zstd -xvf "$archive" ;;
				*.tar)            tar xvf "$archive"        ;;
				*.bz2)            bunzip2 "$archive"        ;;
				*.gz)             gunzip "$archive"         ;;
				*.xz)             unxz "$archive"           ;;
				*.zst)            unzstd "$archive"         ;;
				*.rar)            unrar x "$archive"        ;;
				*.zip)            unzip "$archive"          ;;
				*.Z)              uncompress "$archive"     ;;
				*.7z)             7z x "$archive"           ;;
				*)  echo "don't know how to extract '$archive'..." ;;
			esac
		else
			echo "'$archive' is not a valid file!"
		fi
	done
}

# Make a dated copy of a file or folder. Usage: bak FILE
# Example result: notes.txt.20261229-143000.bak
function bak {
	if [ ! -e "$1" ]; then
		echo "Usage: bak FILE_OR_FOLDER"
		return 1
	fi
	local source="${1%/}"
	command cp -a -- "$source" "$source.$(date +%Y%m%d-%H%M%S).bak"
}

# Copy with a progress display. Usage: cpp SOURCE DESTINATION
# Unlike cp, this overwrites an existing destination file without asking.
function cpp {
	if type -P rsync >/dev/null; then
		rsync -ah --info=progress2 -- "$1" "$2"
	else
		echo "rsync is not installed, so there is no progress display"
		command cp -aiv -- "$1" "$2"
	fi
}

# Search for text inside all files below the current folder. Usage: ftext "TEXT"
# -i ignore case   -I skip binary files   -H show file name
# -r include subfolders   -n show line number
# Optional: add -F to treat the text literally instead of as a pattern
function ftext {
	command grep -iIHrn --color=always -e "$1" . | command less -R
}

# Copy a file into a folder, then go there. Usage: cpg FILE FOLDER
function cpg {
	if [ -d "$2" ]; then
		command cp -i -- "$1" "$2" && cd -- "$2"
	else
		command cp -i -- "$1" "$2"
	fi
}

# Move a file into a folder, then go there. Usage: mvg FILE FOLDER
function mvg {
	if [ -d "$2" ]; then
		command mv -i -- "$1" "$2" && cd -- "$2"
	else
		command mv -i -- "$1" "$2"
	fi
}

# Create a folder, then go there. Usage: mkdirg FOLDER
function mkdirg {
	command mkdir -p -- "$1" && cd -- "$1"
}

# Go up several folders at once. Usage: up 4   (up on its own goes up one)
function up {
	local path="" i
	for ((i = 0; i < ${1:-1}; i++)); do
		path+="../"
	done
	cd "${path:-.}"
}

# Show the last two parts of the current path, e.g. projects/website
function pwdtail {
	pwd | awk -F/ '{nlast = NF - 1; print $nlast "/" $NF}'
}

# Optional: list the files automatically after each cd. Remove the #s to use it.
# function cd {
# 	builtin cd "$@" && ls
# }


#######################################################
# 9. SYSTEM FUNCTIONS
# Identify the Linux distribution and install the extra
# programs that this file can use.
#######################################################

# Print the distribution family: debian, redhat, suse, arch, etc.
# The body is in ( ) so variables from os-release don't leak into your shell.
function distribution {
	(
		ID="" ID_LIKE=""
		[ -r /etc/os-release ] && . /etc/os-release
		case " $ID $ID_LIKE " in
			*" debian "*|*" ubuntu "*)              echo "debian" ;;
			*" rhel "*|*" fedora "*|*" centos "*)   echo "redhat" ;;
			*suse*)                                 echo "suse" ;;
			*" arch "*)                             echo "arch" ;;
			*" gentoo "*)                           echo "gentoo" ;;
			*" mandriva "*|*" mageia "*)            echo "mandriva" ;;
			*" slackware "*)                        echo "slackware" ;;
			*)                                      echo "unknown" ;;
		esac
	)
}

# Show the operating system name, version and kernel
function ver {
	if [ -r /etc/os-release ]; then
		( . /etc/os-release && echo "${PRETTY_NAME:-$NAME}" )
	elif [ -s /etc/issue ]; then
		cat /etc/issue
	else
		echo "Error: Unknown distribution"
		return 1
	fi
	uname -a
}

# Install the optional programs used by this file. Run it once on a new machine.
# Packages are installed one by one, so one missing package doesn't stop the rest.
#   multitail  view several logs     tree    folder tree
#   joe        text editor           rsync   used by cpp
#   curl       used by whatsmyip     fzf     fuzzy history search
#   zoxide     smarter cd
function install_bashrc_support {
	local -a installer
	local package

	case "$(distribution)" in
		debian)   installer=(sudo apt-get install -y) ;;
		redhat)
			# Some of these packages need the EPEL repository on RHEL-type systems
			if type -P dnf >/dev/null; then
				installer=(sudo dnf install -y)
			else
				installer=(sudo yum install -y)
			fi ;;
		suse)     installer=(sudo zypper install -y) ;;
		arch)     installer=(sudo pacman -S --needed --noconfirm) ;;
		gentoo)   installer=(sudo emerge) ;;
		mandriva) installer=(sudo urpmi) ;;
		*)
			echo "No install support for this distribution"
			return 1 ;;
	esac

	for package in multitail tree joe rsync curl fzf zoxide; do
		"${installer[@]}" "$package" || echo "Could not install $package"
	done
}


#######################################################
# 10. NETWORK FUNCTIONS
# Show addresses and connections, using the modern ip and
# ss commands instead of ifconfig and netstat.
#######################################################

# Summary of addresses, hardware (MAC) addresses, gateway and DNS servers
function netinfo {
	echo "--------------- Network Information ---------------"
	echo "Addresses:"
	ip -brief address
	echo ""
	echo "Hardware addresses:"
	ip -brief link
	echo ""
	echo "Default gateway:"
	ip route show default
	echo ""
	echo "DNS servers:"
	awk '/^nameserver/ {print $2}' /etc/resolv.conf
	echo "---------------------------------------------------"
}

# Show this machine's local and public IP addresses.
# The public address comes from ifconfig.me, an outside website.
function whatsmyip {
	local internal external
	internal=$(ip -4 route get 1.1.1.1 2>/dev/null | sed -n 's/.* src \([0-9.]*\).*/\1/p')
	external=$(curl -fs --max-time 5 https://ifconfig.me/ip)
	echo "Internal IP: ${internal:-not found}"
	echo "External IP: ${external:-not found}"
}
alias whatismyip='whatsmyip'

# Count the current web connections (ports 80 and 443) from each address
function ipview {
	ss -Htn state established '( sport = :80 or sport = :443 )' |
		awk '{print $4}' | sed 's/:[0-9]*$//' | sort | uniq -c | sort -n
}


#######################################################
# 11. SERVER FUNCTIONS
# View Apache logs, and edit Apache, PHP and MySQL settings
# without having to remember where each file is kept.
#######################################################

# Helper for the functions below: opens the config file that exists.
# If there are several, it asks which one to edit.
# Usage: __edit_config NAME POSSIBLE_PATH...
function __edit_config {
	local name="$1" path
	local -a found=()
	shift
	for path in "$@"; do
		[ -f "$path" ] && found+=("$path")
	done

	if [ ${#found[@]} -eq 0 ]; then
		echo "Error: $name could not be found."
		echo "Searching for possible locations:"
		sudo updatedb && locate "$name"
	elif [ ${#found[@]} -eq 1 ]; then
		sedit "${found[0]}"
	else
		select path in "${found[@]}"; do
			[ -n "$path" ] && sedit "$path"
			break
		done
	fi
}

# Watch the Apache logs
function apachelog {
	if [ -d /var/log/httpd ]; then
		cd /var/log/httpd && command ls -xAh && command multitail --no-repeat -c -s 2 /var/log/httpd/*_log
	else
		cd /var/log/apache2 && command ls -xAh && command multitail --no-repeat -c -s 2 /var/log/apache2/*.log
	fi
}

# Edit the Apache configuration
function apacheconfig {
	__edit_config "apache2.conf" /etc/httpd/conf/httpd.conf /etc/apache2/apache2.conf
}

# Edit the PHP configuration. Debian and Ubuntu keep one file per PHP version.
function phpconfig {
	__edit_config "php.ini" /etc/php.ini /etc/php/php.ini /etc/php/*/*/php.ini \
		/etc/php5/php.ini /etc/php5/apache2/php.ini /usr/bin/php5/bin/php.ini
}

# Edit the MySQL / MariaDB configuration
function mysqlconfig {
	__edit_config "my.cnf" /etc/my.cnf /etc/mysql/my.cnf /usr/local/etc/my.cnf \
		/usr/bin/mysql/my.cnf ~/my.cnf ~/.my.cnf
}


#######################################################
# 12. TEXT FUNCTIONS
# Small text helpers, also useful in pipelines.
#######################################################

# Encode or decode ROT13. Usage: rot13 "text"   or   echo text | rot13
function rot13 {
	if [ $# -eq 0 ]; then
		tr 'A-Za-z' 'N-ZA-Mn-za-m'
	else
		echo "$*" | tr 'A-Za-z' 'N-ZA-Mn-za-m'
	fi
}

# Remove spaces from the start and end of some text. Usage: trim "  text  "
function trim {
	local var="$*"
	var="${var#"${var%%[![:space:]]*}"}"  # Remove leading whitespace
	var="${var%"${var##*[![:space:]]}"}"  # Remove trailing whitespace
	echo -n "$var"
}


#######################################################
# 13. PROMPT
# Two styles are included. Choose one with PROMPT_STYLE below.
#
# "git" - short, with full git details:
#
#   alice@devbox ~/dev/site git:(main↑1 +1 +2 ~1)
#   (0) >
#
# From left to right: user and computer; folder; git branch.
#   ↑1 / ↓1         commits to push / to pull (as of the last git fetch)
#   green +1 ~1 -1  staged files: added, changed, deleted
#   red   +2 ~1 -1  unstaged files: new, changed, deleted
#   red   x1        files with merge conflicts
# (0) is the last command's exit code: green 0 = worked, red = failed.
#
# "detailed" - more about the system:
#
#   (Tue Dec-29 2:30:00pm)-(CPU 3.1%:0:Net 12)-(user:~/site)-(24K:7)-(main)
#   >
#
# From left to right: date and time; CPU use, background jobs
# and TCP connections; user (plus host name over SSH) and
# folder; size and number of files; git branch.
# If the last command failed, an extra line explains why.
#######################################################

# Which prompt to use: "git" or "detailed". Run rbrc after changing it.
PROMPT_STYLE="git"

# Branch icon for the "git" style. It needs a Nerd Font or Powerline font on the
# computer you are typing on. If you see a box or a ?, use: PROMPT_GIT_ICON=""
PROMPT_GIT_ICON=$'\xee\x82\xa0'

# ---------- "git" style ----------

# Read the git state of the current folder into the __git_* variables.
# Returns 1 when the folder is not inside a git project.
function __read_git_status {
	local info
	__git_branch="" __git_sync="" __git_staged="" __git_unstaged=""

	# A single git call supplies everything. Turning off optional locks stops
	# the prompt from getting in the way of other git commands.
	info=$(GIT_OPTIONAL_LOCKS=0 git status --porcelain=v2 --branch 2>/dev/null) || return 1

	# awk counts the files and prints four values separated by |
	# In each file line, the 1st letter is the staged state, the 2nd is unstaged.
	IFS='|' read -r __git_sync __git_staged __git_unstaged __git_branch < <(
		awk '
			function show(mark, n) { return n ? " " mark n : "" }
			$2 == "branch.oid"  { commit = substr($3, 1, 7) }
			$2 == "branch.head" { branch = $3 }
			$2 == "branch.ab"   { ahead = substr($3, 2) + 0; behind = substr($4, 2) + 0 }
			$1 == "?"           { new++ }
			$1 == "u"           { conflict++ }
			$1 == "1" || $1 == "2" {
				x = substr($2, 1, 1); y = substr($2, 2, 1)
				if (x == "A" || x == "C") s_add++; else if (x == "D") s_del++; else if (x != ".") s_mod++
				if (y == "A") new++;  else if (y == "D") u_del++; else if (y != ".") u_mod++
			}
			END {
				if (branch == "(detached)") branch = commit
				print (ahead ? "↑" ahead : "") (behind ? "↓" behind : "") "|" \
					show("+", s_add) show("~", s_mod) show("-", s_del) "|" \
					show("+", new) show("~", u_mod) show("-", u_del) show("x", conflict) "|" \
					branch
			}' <<< "$info"
	)
}

function __setprompt_git {
	local LAST_COMMAND=$? # Must come first, or the exit code is lost

	# Colours, from the 256-colour palette
	local YELLOW="\[\033[38;5;180m\]"
	local BLUE="\[\033[38;5;75m\]"
	local PURPLE="\[\033[38;5;176m\]"
	local CYAN="\[\033[38;5;73m\]"
	local GREEN="\[\033[38;5;114m\]"
	local RED="\[\033[38;5;168m\]"
	local NOCOLOR="\[\033[0m\]"

	# User, computer and folder
	PS1="${YELLOW}\u@\h ${BLUE}\w"

	# Git details, only inside a git project.
	# The \$ matters: it stops bash running code hidden in a branch name.
	if __read_git_status; then
		PS1+=" ${YELLOW}git${NOCOLOR}:(${PURPLE}${PROMPT_GIT_ICON}\${__git_branch}"
		PS1+="${CYAN}${__git_sync}${GREEN}${__git_staged}${RED}${__git_unstaged}${NOCOLOR})"
	fi

	# Second line: exit code of the last command, then where you type
	if ((LAST_COMMAND == 0)); then
		PS1+="\n${GREEN}(0)"
	else
		PS1+="\n${RED}(${LAST_COMMAND})"
	fi
	PS1+="${NOCOLOR} > "

	# PS2 is shown when a command continues on the next line
	PS2="> "
}

# ---------- "detailed" style ----------

# Work out CPU use since the previous prompt and store it in __cpu_usage.
# /proc/stat only holds running totals, so two readings are compared.
function __update_cpu {
	local label user nice system idle iowait irq softirq steal rest
	local busy total busy_diff total_diff tenths
	read -r label user nice system idle iowait irq softirq steal rest < /proc/stat
	busy=$((user + nice + system + irq + softirq + steal))
	total=$((busy + idle + iowait))
	busy_diff=$((busy - ${__cpu_busy:-0}))
	total_diff=$((total - ${__cpu_total:-0}))
	if ((total_diff > 0)); then
		tenths=$((busy_diff * 1000 / total_diff))
		__cpu_usage="$((tenths / 10)).$((tenths % 10))"
	fi
	__cpu_busy=$busy
	__cpu_total=$total
}

# Print the current CPU use, measured over half a second. Usage: cpu
# (The body is in ( ) so it doesn't affect the figure used by the prompt.)
unalias cpu 2>/dev/null
function cpu {
	( __update_cpu; sleep 0.5; __update_cpu; echo "$__cpu_usage" )
}

function __setprompt {
	local LAST_COMMAND=$? # Must come first, or the exit code is lost

	# Colours. The \[ \] marks tell bash that these take up no space on screen.
	local DARKGRAY="\[\033[1;30m\]"
	local RED="\[\033[0;31m\]"
	local LIGHTRED="\[\033[1;31m\]"
	local GREEN="\[\033[0;32m\]"
	local BROWN="\[\033[0;33m\]"
	local BLUE="\[\033[0;34m\]"
	local MAGENTA="\[\033[0;35m\]"
	local CYAN="\[\033[0;36m\]"
	local NOCOLOR="\[\033[0m\]"

	# Error line, only shown if the last command failed
	PS1=""
	if ((LAST_COMMAND != 0)); then
		local reason
		case $LAST_COMMAND in
			1)   reason="General error" ;;
			2)   reason="Missing keyword, command, or permission problem" ;;
			126) reason="Permission problem or command is not an executable" ;;
			127) reason="Command not found" ;;
			128) reason="Invalid argument to exit" ;;
			130) reason="Stopped by Control-C" ;;
			*)
				# Codes above 128 mean "stopped by signal number (code - 128)"
				if ((LAST_COMMAND > 128)) && reason=$(kill -l $((LAST_COMMAND - 128)) 2>/dev/null) && [[ -n $reason ]]; then
					reason="Stopped by signal $reason"
				else
					reason="Unknown error code"
				fi ;;
		esac
		PS1+="${DARKGRAY}(${LIGHTRED}ERROR${DARKGRAY})-(${RED}Exit Code ${LIGHTRED}${LAST_COMMAND}${DARKGRAY})-(${RED}${reason}${DARKGRAY})${NOCOLOR}\n"
	fi

	# Date and time
	local today now
	printf -v today '%(%a %b-%-d)T' -1
	printf -v now '%(%-I:%M:%S%P)T' -1
	PS1+="${DARKGRAY}(${CYAN}${today} ${BLUE}${now}${DARKGRAY})-"

	# CPU use, and number of background jobs (\j)
	__update_cpu
	PS1+="(${MAGENTA}CPU ${__cpu_usage}%${DARKGRAY}:${MAGENTA}\j"

	# TCP connections. Mostly useful on a server; delete this line if unwanted.
	PS1+="${DARKGRAY}:${MAGENTA}Net $(cat /proc/net/tcp /proc/net/tcp6 2>/dev/null | awk '$1 != "sl" {n++} END {print n + 0}')"
	PS1+="${DARKGRAY})-"

	# User name (\u), plus the host name (\h) when connected over SSH
	if [[ -n $SSH_CLIENT || -n $SSH2_CLIENT ]]; then
		PS1+="(${RED}\u@\h"
	else
		PS1+="(${RED}\u"
	fi

	# Current folder (\w)
	PS1+="${DARKGRAY}:${BROWN}\w${DARKGRAY})-"

	# Total size and number of files in the current folder
	PS1+="(${GREEN}$(command ls -lAh 2>/dev/null | awk 'NR == 1 {print $2}')${DARKGRAY}:"
	PS1+="${GREEN}$(command ls -A 2>/dev/null | wc -l)${DARKGRAY})"

	# Git branch, or the short commit ID if no branch is checked out.
	# The \$ matters: it stops bash running code hidden in a branch name.
	__git_branch=$(git branch --show-current 2>/dev/null)
	[[ -z $__git_branch ]] && __git_branch=$(git rev-parse --short HEAD 2>/dev/null)
	[[ -n $__git_branch ]] && PS1+="-(${CYAN}\${__git_branch}${DARKGRAY})"

	# Second line: a green > for normal users, a red > for root
	if ((EUID != 0)); then
		PS1+="\n${GREEN}>${NOCOLOR} "
	else
		PS1+="\n${RED}>${NOCOLOR} "
	fi

	# PS2 is shown when a command continues on the next line
	PS2="${DARKGRAY}>${NOCOLOR} "
}

PS3='Please enter a number from above list: ' # Shown by "select" menus
PS4='+ '                                      # Shown by "set -x" when debugging

# Run before every prompt: rebuild the prompt, then save the last command to the
# history file. The prompt must stay first so it sees the correct exit code.
if [[ $PROMPT_STYLE == "detailed" ]]; then
	PROMPT_COMMAND='__setprompt; history -a'
else
	PROMPT_COMMAND='__setprompt_git; history -a'
fi


#######################################################
# 14. OPTIONAL TOOLS
# Each one is loaded only if it is installed. Keep this
# section last, because zoxide adds to PROMPT_COMMAND.
# To install them, run: install_bashrc_support
#######################################################

# fzf: Ctrl-R searches history, Ctrl-T finds files, Alt-C jumps to a folder
if type -P fzf >/dev/null; then
	if __fzf_setup=$(fzf --bash 2>/dev/null); then
		eval "$__fzf_setup"
	else
		# Versions before 0.48 keep the key bindings in a separate file
		for __fzf_file in /usr/share/doc/fzf/examples/key-bindings.bash \
			/usr/share/fzf/shell/key-bindings.bash \
			/usr/share/fzf/key-bindings.bash; do
			if [ -f "$__fzf_file" ]; then
				. "$__fzf_file"
				break
			fi
		done
	fi
	unset __fzf_setup __fzf_file
fi

# zoxide: "z NAME" jumps to a folder you have visited before
if type -P zoxide >/dev/null; then
	eval "$(zoxide init bash)"
fi
