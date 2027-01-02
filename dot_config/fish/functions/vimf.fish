function vimf --description 'Pick a file to edit'
    set -l file (fzf --no-multi --preview 'bat --color=always --style=numbers -- {} 2>/dev/null || cat -- {}')
    or return
    set -l cmd nvim -- "$file"
    status is-interactive; and builtin history append (string join ' ' -- (string escape -- $cmd))
    run $cmd
end
