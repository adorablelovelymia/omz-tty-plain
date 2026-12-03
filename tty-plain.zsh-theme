# tty-plain -- 纯 ASCII、16 色、面向真实 tty 的 oh-my-zsh 主题
# 适用：TERM=linux 控制台、串口终端、tmux/screen、SSH 无真彩色场景
# 不需要 Powerline / Nerd Font，任何等宽字体都能完整显示
#
# 安装：放到 $ZSH_CUSTOM/themes/tty-plain.zsh-theme
#       ~/.zshrc 里 ZSH_THEME="tty-plain"

# ---------------- git 状态符号 ----------------
ZSH_THEME_GIT_PROMPT_PREFIX="%{$fg_bold[blue]%}[git:%{$fg_bold[yellow]%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$fg_bold[blue]%}]%{$reset_color%} "
ZSH_THEME_GIT_PROMPT_DIRTY=""
ZSH_THEME_GIT_PROMPT_CLEAN=""
ZSH_THEME_GIT_PROMPT_UNTRACKED="%{$fg[red]%}?"
ZSH_THEME_GIT_PROMPT_ADDED="%{$fg[green]%}+"
ZSH_THEME_GIT_PROMPT_MODIFIED="%{$fg[red]%}!"
ZSH_THEME_GIT_PROMPT_DELETED="%{$fg[red]%}-"
ZSH_THEME_GIT_PROMPT_RENAMED="%{$fg[magenta]%}r"
ZSH_THEME_GIT_PROMPT_UNMERGED="%{$fg[red]%}U"
ZSH_THEME_GIT_PROMPT_STASHED="%{$fg[cyan]%}S"
ZSH_THEME_GIT_PROMPT_AHEAD="%{$fg[green]%}>"
ZSH_THEME_GIT_PROMPT_BEHIND="%{$fg[yellow]%}<"
ZSH_THEME_GIT_PROMPT_DIVERGED="%{$fg[red]%}<>"

# ---------------- 环境信息 ----------------
_tty_plain_env() {
  if [[ -n $VIRTUAL_ENV ]]; then
    print -n " %{$fg[green]%}(${VIRTUAL_ENV:t})%{$reset_color%}"
  elif [[ -n $CONDA_DEFAULT_ENV && $CONDA_DEFAULT_ENV != base ]]; then
    print -n " %{$fg[green]%}(conda:${CONDA_DEFAULT_ENV})%{$reset_color%}"
  fi
}

# ---------------- 提示符 ----------------
# 第一行：user@host:tty  路径  [git:分支 状态符号]  (虚拟环境)  [N job]  时间
# 第二行：[exit N] $（root 为 #）
PROMPT=$'%{$fg_bold[green]%}%n%{$reset_color%}@%{$fg_bold[cyan]%}%m%{$reset_color%}:%{$fg[white]%}${TTY:t}%{$reset_color%} %{$fg_bold[blue]%}%~%{$reset_color%} $(git_prompt_info)$(git_prompt_status)$(_tty_plain_env)%(1j. %{$fg[magenta]%}[%j job]%{$reset_color%} .)%{$fg[white]%}%D{%H:%M:%S}%{$reset_color%}\n%(?..%{$fg_bold[red]%}[exit %?]%{$reset_color%} )%{$fg_bold[red]%}%(!.#.$)%{$reset_color%} '