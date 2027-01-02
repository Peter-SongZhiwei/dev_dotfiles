function livegrep --description 'Search file contents as you type, then open a match in Neovim'
    set -lx LIVEGREP_ROOT .
    if set -q argv[1]
        test -d "$argv[1]"; or return 1
        set LIVEGREP_ROOT "$argv[1]"
    end
    set -l viewer bat
    command -q bat; or set viewer batcat

    # Pass the root as data to the reload shell; never change the caller's directory.
    fzf --disabled --ansi --layout=reverse --delimiter=: \
        --prompt='Search contents> ' \
        --header='Type to search · Ctrl+F: fuzzy-filter results · Esc: close' \
        --with-shell='/bin/sh -c' \
        --bind 'change:reload:rg --line-number --with-filename --no-heading --color=always --smart-case -- {q} "$LIVEGREP_ROOT" || true' \
        --bind 'ctrl-f:unbind(change)+enable-search+clear-query+change-prompt(Fuzzy filter> )' \
        --bind 'enter:become(nvim +{2} -- {1})' \
        --preview "$viewer --color=always --style=numbers --highlight-line {2} -- {1}" \
        --preview-window='right,60%,+{2}/2' </dev/null
end
