function tmuxa --description 'Attach to or switch to a tmux session'
    set -l session (__pick_tmux_session Attach)
    or return
    if test -n "$TMUX"
        tmux switch-client -t "=$session"
    else
        tmux attach-session -t "=$session"
    end
end
