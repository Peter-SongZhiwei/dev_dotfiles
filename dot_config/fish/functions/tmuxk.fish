function tmuxk --description 'Choose a tmux session and confirm before killing it'
    set -l session (__pick_tmux_session Kill)
    or return
    if gum confirm "Kill tmux session '$session'?"
        tmux kill-session -t "=$session"
    else
        echo 'Cancelled.'
    end
end
