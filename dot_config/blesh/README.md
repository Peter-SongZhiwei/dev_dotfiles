# How the colorful Bash Tab menu works

## What you see

Type `ls sample-` and press **Tab** when several filenames match:

```text
$ ls sample-dir
  sample-dir    sample-image.png    sample-run.sh
```

The first line previews the current choice in the terminal's normal text color. Only the candidate list is colored: file types and common extensions use the eza palette, and the active candidate has a mauve background (`#cba6f7`). Bash syntax highlighting and inline preview highlighting are disabled.

| Key | Action |
| --- | --- |
| Tab / Shift+Tab | Move forward / backward through candidates. |
| Enter | Accept the highlighted candidate without running the command. |
| Ctrl+Q | Close the menu and restore the original input. |
| Ctrl+X, then Ctrl+G | Alternate way to cancel and restore the input. |
| Ctrl+G alone | Dismiss completion and open file-content search if fzf is installed. |

## Enable it on another machine

After pulling the updated dotfiles repository, run `chezmoi apply` and open a new interactive Bash tab. Chezmoi installs a pinned, SHA-256-verified `ble.sh` release into `~/.local/share/blesh/` using `.chezmoiexternal.toml`. The first apply needs access to GitHub Releases. There is no separate install command; `~/.bashrc` loads `~/.config/blesh/config.bash` after mise selects the tool versions and before `ble-attach`.

## Who does what?

- **Bash** runs commands. **ble.sh** (Bash Line Editor) handles interactive editing and draws the completion list. Bash sources the installed editor from `~/.local/share/blesh/ble.sh` via `~/.bashrc`. If `ble.sh` is unavailable, Bash uses Readline and `~/.inputrc` instead.
- **eza** runs when you execute `ls` or `ll` in this setup. It doesn't generate or draw the Tab menu. `ble.sh` finds filename matches and checks their types with Bash tests such as `-d` for a directory, `-h` for a symlink, and `-x` for an executable file. The color rules can additionally match suffixes such as `.png` and `.zip`.
- **fzf** is separate. It draws the search UI for Ctrl+G and Ctrl+R, using `~/.config/fzfrc`. It isn't needed for ordinary Tab completion. Ghostty supplies the terminal palette and renders the colors; it doesn't choose candidates.

## How the colors are configured

`~/.config/blesh/config.bash` sets `bleopt filename_ls_colors` to a fixed palette copied from the current eza theme (`~/.config/eza/theme.yml`). The rules use `LS_COLORS` syntax but are passed only to `ble.sh`; they do not set the global `LS_COLORS` variable.

For example, `di=38;2;137;180;250` sets directories (`di`) to a 24-bit foreground color (`38;2`). The RGB values `137, 180, 250` are eza's directory blue, `#89b4fa`. The selection background is set separately with `menu_complete_selected`.

Bash startup does not read eza's YAML or run chezmoi. Changing eza's theme does not automatically change the Tab menu. To adjust the menu palette, edit `filename_ls_colors` or `menu_complete_selected` in the chezmoi source `dot_config/blesh/config.bash`, apply `~/.config/blesh/config.bash`, and open a new Bash tab.

The installed editor lives under `~/.local/share/blesh/`. This README is managed by chezmoi under `dot_config/blesh/`. None of this changes Pi's own input or theme.
