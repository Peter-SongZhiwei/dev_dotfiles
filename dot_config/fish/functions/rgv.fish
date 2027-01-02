function rgv --description 'Pick a ripgrep match and open its line in Neovim'
    if not set -q argv[1]
        echo '用法: rgv 搜索词 [路径或 rg 参数...]' >&2
        return 1
    end
    rg --line-number --with-filename --no-heading --color=never $argv |
        fzf --delimiter=: --layout=reverse --height=80% \
            --bind 'enter:become(nvim +{2} -- {1})'
end
