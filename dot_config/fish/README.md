# Fish Shell Configuration

个人 Fish Shell 配置，由 `chezmoi` 管理并同步。

## 文件结构与加载顺序

Fish 启动时按 `conf.d/*.fish`（词法序）→ `config.fish` 加载，`functions/*.fish` 按需自动加载：

| 路径 | 作用 | chezmoi 管理 |
| --- | --- | --- |
| `conf.d/00-local.fish` | 机器本地配置（代理端口、本机工具链路径等，非交互 Shell 也会加载） | 否（已加入 `.chezmoiignore`） |
| `conf.d/10-env.fish` | 通用 `PATH`（Homebrew、`mise` shims、`opencode`、`bun`、`~/.local/bin` 等）、`EDITOR=nvim`、`EZA_CONFIG_DIR`、`FZF_DEFAULT_OPTS*` | 是 |
| `conf.d/30-aliases.fish` | 交互式常用别名、`rl` 重载函数、`cdws` 跳仓库根目录 | 是 |
| `config.fish` | 关闭欢迎语与终端标题覆盖；初始化 `fzf`、`starship`、`zoxide`；绑定快捷键 | 是 |
| `functions/*.fish` | 自定义自动加载函数 | 是 |
| `fish_variables` | Fish 运行时 universal variables 状态文件 | 否（已加入 `.chezmoiignore`） |

> 注：在 macOS 上，Homebrew 的 `vendor_conf.d` 会在 `config.fish` 之前激活 `mise`。本配置坚持使用进程级 `PATH`（`fish_add_path --path`），避免污染持久化 universal variables。

## 快捷键（`config.fish`）

| 快捷键 | 行为 |
| --- | --- |
| `Ctrl+G` | 取消当前命令行并启动 `livegrep` 全文检索 |
| `Ctrl+T` | 交换字符（`transpose-chars`；已关闭 `FZF_CTRL_T_COMMAND`） |
| `Ctrl+Q` / `Ctrl+X, Ctrl+G` | 取消当前输入 |
| `Alt+L` | 清屏（`Ctrl+L` 设为无操作，让位给 tmux / Neovim 窗格导航） |
| `Ctrl+Left/Right`、`Alt+Left/Right` | 按词左右移动光标 |
| `Shift+Tab` | 保留给 `fzf`（补全菜单打开时退回给 Fish） |

## 常用别名（`conf.d/30-aliases.fish`）

- **编辑与重载**：`vim` (`nvim`)、`vi` (`nvim --clean`)、`vf` / `vfa`（编辑 Fish 配置与别名）、`vb` / `vba` / `vbl` / `vbs` / `vin` / `vssh` / `vsudo`、`rl` / `sb`（重新 `exec` 登录 Fish）、`sba`（重载别名）、`stmux`（重载 tmux 配置）。
- **目录与列表**：`z` / `zi` / `cd`（由 `zoxide --cmd cd` 提供）、`cdws`（回到当前 Git 仓库根目录）、`ls` / `ll` / `l` / `lm` / `la` / `lh`（基于 `eza`）。
- **Git 快捷操作**：`gs`、`gl`、`gb`、`gr`、`grs`、`grh`、`gc`、`gspr`、`gsp`、`gclean`、`gsync-hard`、`gupdate`（大多通过 `run` 打印实际命令后执行）。
- **其他**：`yank`（macOS 下映射到 `pbcopy`）、`osr`（`opencode service restart`）。

## 自定义函数（`functions/`）

| 函数 | 说明 |
| --- | --- |
| `run` | 以安全转义格式回显命令并执行 |
| `livegrep [dir]` | `rg` + `fzf` 实时全文搜索，`Ctrl+F` 切换模糊过滤，回车直接用 `nvim` 打开对应行 |
| `rgv <query> [args...]` | `rg` 搜索结果经 `fzf` 选择后在 `nvim` 对应行打开 |
| `vimf` | `fzf` + `bat` 预览选择文件并用 `nvim` 打开，同时写入历史记录 |
| `cdf` | `fd` + `fzf` 模糊选择目录或文件（选文件时跳转其父目录）并列出内容 |
| `y` | 启动 `yazi`，退出时自动切换到停留目录 |
| `tmuxa` / `tmuxk` | 通过 `fzf` 选择 tmux 会话并附着/切换（`tmuxa`）或确认后销毁（`tmuxk`）；依赖内部辅助函数 `__pick_tmux_session` |
| `dl <remote...>` | 使用 `scp` 下载远程文件到 `~/tmp/` |
| `rm_archives` | 仅扫描当前目录常见压缩包并通过 `gum confirm` 确认后删除 |
| `show_path [VAR]` | 逐项彩色展示 `PATH`（或指定冒号分隔变量）并标注空字段或不存在路径 |
| `versions [tools...]` | 汇总查询常用开发工具版本 |

## 机器本地配置（`conf.d/00-local.fish`）

不要将机器特定路径或代理提交到 chezmoi；请直接写在本地 `~/.config/fish/conf.d/00-local.fish`，例如：

```fish
# Machine-local settings, also needed by non-interactive shells.
fish_add_path --path /opt/homebrew/opt/rustup/bin
set -gx PROXY_PORT 7890
set -gx http_proxy "http://127.0.0.1:$PROXY_PORT"
set -gx https_proxy $http_proxy
set -gx no_proxy "localhost,127.0.0.1,::1"
set -gx NO_PROXY $no_proxy
```

## 跨平台说明

- `conf.d/10-env.fish` 中的 `/opt/homebrew/bin` 等路径在非 macOS 机器上会被 `fish_add_path` 自动跳过。
- `conf.d/30-aliases.fish` 中的 `alias yank pbcopy` 面向 macOS；Linux 机器如需剪贴板别名可在 `00-local.fish` 中覆盖。
