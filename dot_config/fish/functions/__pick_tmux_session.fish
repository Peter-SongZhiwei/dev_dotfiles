function __pick_tmux_session --argument-names action
    for tool in tmux fzf
        if not command -q $tool
            echo "$tool is required." >&2
            return 1
        end
    end
    set -l sessions (tmux list-sessions -F '#{session_name}' 2>/dev/null)
    if not set -q sessions[1]
        echo 'No active tmux sessions.' >&2
        return 1
    end
    printf '%s\n' $sessions | fzf --no-multi --prompt="$action tmux session > " \
        --header='↑/↓: select | Enter: choose | Esc: cancel'
end
