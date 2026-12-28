---
name: chezmoi-sync
description: Sync dotfiles across machines via chezmoi and GitHub. Use when asked to sync, push, pull, or apply dotfiles on this machine or remote machines over SSH. Detects merge conflicts and reports them instead of auto-resolving.
---

# Chezmoi + GitHub dotfiles sync

Edit dotfiles on any machine, publish via chezmoi + GitHub (`origin/main`), and apply across machines according to machine scope.

## Scopes & topology

Classify the local machine before any chezmoi, Git, or Pi action:

| Scope | Condition | Machines | Sync path | Version report |
| --- | --- | --- | --- | --- |
| **ZTE** | `USER_TAG` non-empty | `NewStarOS` (normalize `NewStartOS`), `187vm`, `187host`, `18host`, `113host` (`18vm` retired 2026-11-27, out of scope) | GitHub + SSH across all 5 ZTE machines | `~/.config/chezmoi-sync/software-versions-zte.md` |
| **Standalone Mac** | macOS & `USER_TAG` empty/unset | Local Mac only | GitHub + local only | `~/.config/chezmoi-sync/software-versions-mac.md` |

- **Strict isolation:** Never SSH between ZTE and Mac (even for version checks or unreachable placeholders), and never add the Mac to `ZTE_MACHINES`. Changes cross groups asynchronously via GitHub.
- **ZTE mandatory full sync:** From any ZTE machine, every sync request **or `git push` to GitHub** must immediately complete the full workflow (steps 0 → 1 → 2 → 3) on all five ZTE machines. Never stop after `git push`.
- **Mac sync:** Runs only steps 0 → 1 → 2 locally; never runs step 3.

## Management scope & safety rules

Stay aligned with `~/.local/share/chezmoi/AGENTS.md`:
- **Managed:** `~/.config` (per ignore/safety rules), `~/.bash*` (no history/secrets/runtime state), `~/.pi/agent` (respect `PI_CODING_AGENT_DIR`; exclude `auth.json`, sessions, caches, installed packages, runtime state; audit `mcp.json`/`models.json` for secrets), and VS Code `~/.config/Code/User/{settings,keybindings}.json` on local desktops only (never SSH/headless).
- **macOS:** Never deploy ZTE-specific configs or employee IDs; guard ZTE shell blocks with templates; never delete pre-existing local files excluded by chezmoi.
- **Uncertain files:** Leave unmanaged and report instead of adding automatically.

Always enforce:
- **Never auto-resolve merge conflicts.** On any conflict, STOP and report: host (`local` or host name), conflicted paths, whether local changes would be overwritten, and a review with suggested resolution; then wait for the user.
- Review `chezmoi diff` before `chezmoi apply` or `chezmoi re-add`; never overwrite/delete local changes without reviewing their purpose, and never reset a dirty remote source tree.
- Never commit secrets; keep changes minimal with no unrelated files; preserve templates, `modify_` files, and intentional host-specific config.
- Do not commit or push on edit/review-only requests (an explicit sync request authorizes commit & push).

## 0. Mandatory version check

Run before any `chezmoi`, Git, or Pi update:

```bash
bash ~/.config/chezmoi-sync/versions.sh --all
# Fallback if not yet applied:
bash ~/.local/share/chezmoi/dot_config/chezmoi-sync/executable_versions.sh --all
```

Review the generated scope report and any query failures. Use `chezmoi add` on first creation and `chezmoi re-add` thereafter, then commit and distribute it with your changes. Do not hand-edit reports or upgrade tools just to unify versions.

## 1. Publish local changes

1. Inspect: `chezmoi status --include=files && chezmoi diff --include=files`.
2. If target changes should win, run `chezmoi re-add <target>` (for templates or `modify_` files, edit the source file directly—never replace directives with rendered output). Keep intentional source-tree edits.
3. Stage intended files only (`git add <paths>`), commit with a short specific message, and `git push` (skip commit/push if nothing to publish).
4. If push is rejected, run `git fetch origin`, inspect `git log HEAD..origin/main`, and merge if safe (STOP on conflict).

## 2. Update local machine from GitHub

1. `cd ~/.local/share/chezmoi && git fetch origin && git status -sb && git log HEAD..origin/main --oneline`
2. `git merge origin/main` (merge commits; STOP on conflict).
3. `chezmoi apply` (`--force` only after reviewing the full diff).
4. Run `pi update --all` after `chezmoi apply` so synced package declarations are used. If it fails, report the error and do not claim full sync succeeded.
5. Verify `chezmoi status --include=files` is clean.

## 3. Update remote ZTE machines over SSH (ZTE scope only)

Repeat for each of the other four ZTE hosts (`NewStarOS`, `187vm`, `187host`, `18host`, `113host`, excluding the current machine):

1. **Passwordless SSH check:**
   ```bash
   ssh -o BatchMode=yes -o ConnectTimeout=8 <host> 'echo ok'
   ```
   If this fails, report immediately; never try passwords.
2. **Network check (Google then GitHub):**
   ```bash
   ssh <host> 'curl -sI --max-time 10 https://www.google.com -o /dev/null -w "google=%{http_code}\n"; curl -sI --max-time 10 https://github.com -o /dev/null -w "github=%{http_code}\n"'
   ```
   Report SSH/network issues first. Pull-only only requires fetch access; if a proxy is needed, set `export PROXY_PORT=1080` in `~/.bashrc.local` and git `http.proxy`/`https.proxy` to `http://127.0.0.1:1080`.
3. **Inspect remote state** (use `~/.local/bin/chezmoi` if not in non-interactive `PATH`):
   ```bash
   ssh <host> 'cd ~/.local/share/chezmoi && git fetch origin && git status -sb && git log HEAD..origin/main --oneline'
   ssh <host> 'cd ~/.local/share/chezmoi && chezmoi status --include=files && chezmoi diff --include=files'
   ```
   If dirty or ahead with local commits, warn about conflict risk before proceeding and preserve the dirty tree.
4. **Merge & apply:**
   - `ssh <host> 'cd ~/.local/share/chezmoi && git merge origin/main'` (STOP on conflict).
   - Review post-merge `chezmoi diff` (preserve reviewed target-only changes; ensure VS Code configs stay excluded on headless hosts).
   - `ssh <host> 'cd ~/.local/share/chezmoi && chezmoi apply'` (`--force` only after full diff review).
5. **Update Pi & verify:**
   - `ssh <host> 'pi update --all'` (report any failure; do not claim full sync succeeded).
   - Verify matching revision and clean state:
     ```bash
     ssh <host> 'cd ~/.local/share/chezmoi && git rev-parse HEAD origin/main && chezmoi status --include=files'
     ```

Finish only when all five ZTE machines share the same `origin/main` revision, have clean `chezmoi status --include=files`, and completed `pi update --all`.
