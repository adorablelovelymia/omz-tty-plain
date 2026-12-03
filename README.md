# omz-tty-plain

纯 ASCII、只用 16 色的 oh-my-zsh 主题，专为真实 tty 设计：`TERM=linux` 控制台、串口终端、tmux/screen、无真彩色的 SSH 会话。不需要 Powerline / Nerd Font，任何等宽字体都能完整显示。

## 效果

```
root@arch:tty2 /srv/app [git:main] +?!(venv) [1 job] 15:11:47
#
```

上条命令失败时：

```
[exit 1] #
```

## 显示内容

| 位置 | 内容 |
|---|---|
| 第一行 | `user@host:tty`、完整路径、git 分支 + 状态、virtualenv/conda、后台 job 数、24 小时时间 |
| 第二行 | 上条命令退出码（非 0 时）、`$`（root 为 `#`） |

git 状态符号：`?` 未跟踪、`+` 已暂存、`!` 已修改、`-` 已删除、`r` 重命名、`U` 冲突、`S` stash、`>` 领先远端、`<` 落后远端、`<>` 分叉。

## 安装

> 这是私人仓库，clone 需要 GitHub 认证。三种方式任选：
>
> ```bash
> gh repo clone adorablelovelymia/omz-tty-plain            # 已 gh auth login
> git clone https://<用户名>:<PAT>@github.com/adorablelovelymia/omz-tty-plain.git
> git clone git@github.com:adorablelovelymia/omz-tty-plain.git   # 已配 SSH key
> ```

```bash
git clone https://github.com/adorablelovelymia/omz-tty-plain.git ~/omz-tty-plain
ln -sf ~/omz-tty-plain/tty-plain.zsh-theme ~/.oh-my-zsh/custom/themes/tty-plain.zsh-theme
```

然后在 `~/.zshrc` 里设置：

```zsh
ZSH_THEME="tty-plain"
```

重载：

```bash
exec zsh
```

## 可选：关掉异步 git 提示

新版 oh-my-zsh 默认异步获取 git 信息（`zle -F` 二次刷新）。真 tty / 串口下想避免多一次重绘，在 `source $ZSH/oh-my-zsh.sh` 之前加：

```zsh
zstyle ':omz:alpha:lib:git' async-prompt no
```

## 为什么不用 256 色 / Powerline 符号

- Powerline 符号位于 Unicode 私用区（U+E000–U+F8FF），Linux console 字体没有这些字形，会显示为方块。
- Linux console 只有 16 色调色板；256 色 SGR 在内核 3.16+ 会被降级到近似色，3.16 之前会被拆成「下划线 + 闪烁 + 颜色」，导致闪屏。
- 本主题只用 `$fg[...]` / `$fg_bold[...]` 与 ASCII 字符，任何终端都能正确渲染。