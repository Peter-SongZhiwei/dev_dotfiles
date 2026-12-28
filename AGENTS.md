Chezmoi Management Guidelines

Goal

Maintain a clean, portable, minimal, and reproducible dotfiles repository using chezmoi.

Prefer correctness and maintainability over tracking every configuration file.

Management Scope

* Manage user-maintained configuration files under `~/.config`, subject to the selection, ignore, and safety rules below.
* Manage user-maintained Bash configuration files matching `~/.bash*` (for example, `.bashrc` and `.bash_aliases`), excluding history, secrets, and runtime state.
* Manage user-maintained Pi configuration under `~/.pi/agent` (respecting `PI_CODING_AGENT_DIR`), including settings, keybindings, global instructions, and user-authored resources. Exclude `auth.json`, sessions, caches, installed packages, and other runtime state; review `mcp.json` and `models.json` for secrets before managing them.
* On local desktop machines only (not SSH/headless machines), manage VS Code `~/.config/Code/User/settings.json` and `~/.config/Code/User/keybindings.json`.
* On macOS MacBooks, do not deploy ZTE-specific configuration or employee-identifying values. Keep general shell configuration managed; guard ZTE-only shell sections with chezmoi templates rather than ignoring entire shell files. Do not delete pre-existing local files just because they are excluded from chezmoi.

1. File Selection

* Manage only user-maintained configuration files that are useful for reproducing the development environment.
* Ignore empty directories unless their existence is explicitly required by an application.
* Ignore empty files unless they have a meaningful purpose.
* Ignore temporary files, caches, logs, backups, swap files, and generated artifacts. The scope-owned chezmoi-sync version reports are intentional managed inventory documents, not disposable artifacts.
* Ignore application runtime state, session state, lock files, and machine-specific data.
* Do not recursively add an entire application directory without inspecting its contents.
* Preserve the original configuration structure whenever possible.

2. Sensitive Information

* Never commit plaintext passwords, access tokens, API keys, private keys, or other secrets.
* Prefer environment variables, secret managers, or chezmoi encryption for sensitive configuration.
* Inspect files for secrets before adding or committing them.
* Treat SSH private keys and authentication credentials as sensitive by default.

3. Synchronization

* Classify machines before synchronization. A non-empty `USER_TAG` selects ZTE scope; macOS with `USER_TAG` empty or unset selects standalone Mac scope.
* ZTE synchronization includes all five ZTE machines (`NewStarOS`, `187vm`, `187host`, `18host`, and `113host`) through GitHub and SSH. Every ZTE sync or chezmoi push triggers the full five-machine ZTE workflow.
* `18vm` was retired on 2026-11-27 and is no longer part of the ZTE scope. Do not include it in version checks, synchronizations, or reports.
* The standalone Mac synchronizes only through GitHub and on itself. Never attempt SSH between the Mac and ZTE machines. A Mac push does not trigger immediate ZTE synchronization, and a ZTE push does not trigger immediate Mac synchronization; changes propagate when the other group next syncs.
* Before syncing, generate only the current scope's version report: `software-versions-zte.md` for all ZTE machines or `software-versions-mac.md` for the Mac alone. Manage and publish each report with that scope's changes; never overwrite the other scope's report.
* Treat chezmoi’s source state as the canonical repository of managed configuration.
* Before synchronization, inspect differences between the current system and chezmoi’s source state.
* Preserve existing templates, conditional configuration, and file attributes.
* Do not replace templates with rendered machine-specific values.
* Do not overwrite or delete local changes without reviewing their purpose.
* Avoid adding unrelated files during synchronization.
* Do not automatically commit or push changes unless explicitly requested.
* If `git merge`/`git pull` reports a conflict, stop and notify the user; review the conflict and show a suggested resolution. Never auto-resolve conflicts.

4. Portability

* Prefer configuration that works across multiple machines.
* Avoid hardcoded home directories, usernames, absolute paths, and device-specific settings.
* Use chezmoi templates for meaningful OS-specific or host-specific differences.
* Do not introduce templates for configurations that do not require them.

5. Minimal Changes

* Make the smallest changes necessary.
* Preserve existing formatting, comments, and ordering unless modification is required.
* Avoid unnecessary file renaming or directory restructuring.
* Avoid introducing placeholder files solely to preserve empty directories.
* Remove obsolete managed entries only after verifying they are no longer needed.

6. Safety

* Never use destructive synchronization options without explicit approval.
* Do not introduce exact_ directories without understanding their deletion behavior.
* Review the impact of changes before running chezmoi apply.
* Do not execute unfamiliar scripts contained in the repository without inspecting them.
* Never delete unmanaged local files merely because they are absent from the repository.

7. Verification

After modifying managed configuration:

1. Check the repository diff.
2. Validate chezmoi’s source state.
3. Preview the changes that chezmoi apply would make.
4. Check for unintended additions, deletions, and secrets.
5. Report changed files and any potential risks.

8. Remote (SSH) Machines

* When syncing to remote machines, first confirm that remote SSH login works (passwordless). After connecting, confirm the remote machine's network connectivity (e.g. whether it can reach GitHub/origin, and whether a proxy is required). If there are SSH or network connection problems, report them to the user first, then execute subsequent operations.
* Check external connectivity (e.g. google.com) before checking GitHub. If no push is needed, only pull/fetch access to origin is required. When a proxy is needed, use port 1080: set `export PROXY_PORT=1080` in `~/.bashrc.local` (machine-specific, not managed by chezmoi) and git `http.proxy`/`https.proxy` to `http://127.0.0.1:1080`.
* When connected over SSH (headless, no GUI), sync with `chezmoi apply`. Use `chezmoi re-add` for local tweaks to already-managed files and `chezmoi add` only for new files.
* Do NOT manage VS Code `settings.json` or `keybindings.json` on SSH/headless machines — they are desktop (GUI) configs and do not apply there.
* Keep SSH-side changes minimal and terminal-focused (shell, tmux, nvim, git).

General Principle

When uncertain whether a file should be managed, leave it unmanaged and report the uncertainty rather than adding it automatically.
