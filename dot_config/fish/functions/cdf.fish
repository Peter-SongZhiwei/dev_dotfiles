function cdf --description 'Jump to a selected directory or a file’s parent'
    set -l selection (begin
        if command -q fd
            fd --hidden --exclude .git --print0
        else
            find . -name .git -prune -o -print0
        end
    end | fzf --read0 --print0 --no-multi --with-shell='/bin/sh -c' \
        --preview 'if [ -d {} ]; then ls -la {}; else bat --color=always --style=numbers -- {} 2>/dev/null || cat -- {}; fi' | string split0)
    set -q selection[1]; or return 1
    if not test -d "$selection"
        set selection (path dirname -- "$selection")
    end
    run cd -- "$selection"; or return
    status is-interactive; and builtin history append "cd -- "(string escape -- "$selection")
    ls -al
end
