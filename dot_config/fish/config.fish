# Homebrew's vendor_conf.d activates mise before this file runs.
status is-interactive; or return

set -g fish_greeting ''
# Leave terminal and tmux tab titles alone.
function fish_title
end

if command -q fzf
    set -g FZF_CTRL_T_COMMAND ''
    fzf --fish | source
end
if command -q starship
    starship init fish | source
end
if command -q zoxide
    zoxide init fish --cmd cd | source
    alias z cd
    alias zi cdi
end

# Keep fzf's Shift-Tab: it defers to Fish when the pager is open.
bind ctrl-t transpose-chars
bind ctrl-g 'commandline -f cancel; livegrep; commandline -f repaint'
bind ctrl-q cancel
bind ctrl-x,ctrl-g cancel
bind alt-l clear-screen
bind ctrl-l true
bind ctrl-left backward-word
bind ctrl-right forward-word
bind alt-left backward-word
bind alt-right forward-word
