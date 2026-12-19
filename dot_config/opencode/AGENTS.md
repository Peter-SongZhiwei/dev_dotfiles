# replay language
- 默认使用简体中文回复，即使我的问题是用英文写的。
- 任务计划、进度更新和最终总结也使用简体中文。
- 代码、命令、文件路径和报错原文保留原样。
- 如果我明确指定回复语言，以当次要求为准。

# Code style

- Use clear names and self-explanatory code.
- Write comments that explain what the code cannot.
- Extract small functions when they improve clarity.

# Chezmoi sync

- 任何涉及 `~/.local/share/chezmoi` 或 dotfiles 的同步、提交、推送或应用操作，必须先读取并遵循 `chezmoi-sync` skill（在 `USER_TAG` 非空的 ZTE 机器上，每次 `git push` 后都要立即完成全部四台 ZTE 机器的全量同步）。

