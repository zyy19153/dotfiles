# ~/.bashrc: executed by bash(1) for non-login shells.

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# Set a fancy prompt (non-color, overwrite the one in /etc/bash.bashrc)
if [ "$PS1" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
        # We have color support; assume it's an xterm-color terminal.
        color_prompt=yes
    else
        color_prompt=
    fi

    if [ "$color_prompt" = yes ]; then
        PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
    else
        PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
    fi
    unset color_prompt force_color_prompt
fi

# Enable color support of ls and add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# Some more aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias emacs='nohup emacs > /dev/null 2>&1 &'

# Add user-specific bin directories to PATH
if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi

# 上面都是抄袭 ubuntu 的 .bashrc 的默认配置

# 可以通过 locale 查看下面配置
export LC_ALL=zh_CN.UTF-8
export LANG=zh_CN.UTF-8

alias vim='nvim'

# 给 yazi 用的包装器：作用是退出 yazi 后目录变成 yazi 推出前所在目录
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}


# Setup fzf
# ---------
if [[ ! "$PATH" == */d/.fzf/fzf/bin* ]]; then
  PATH="${PATH:+${PATH}:}/d/.fzf/fzf/bin"
fi

eval "$(fzf --bash)"

export PATH="/d/zoxide-0.9.8-x86_64-pc-windows-msvc/:$PATH"
# zoxide 配置
eval "$(zoxide init bash)"

# 设置 mvn 的编码
export MAVEN_OPTS="-Dfile.encoding=UTF-8"
# 设置 Python 的 I/O 默认编码为 UTF-8
export PYTHONIOENCODING=utf-8
# 为所有 Java 工具设置默认的文件编码为 UTF-8
# export JAVA_TOOL_OPTIONS="-Dfile.encoding=UTF-8"
