function versions --description 'Report installed tool versions'
    if not set -q argv[1]
        set argv python3 node npm bun rustc cargo gcc clang ruff ty \
            bash fish git cmake tmux nvim rg fd fzf curl mise uv opencode chezmoi
    end
    printf '%-16s %-12s %s\n' TOOL STATUS VERSION ---------------- ------------ -------
    for tool in $argv
        set -l flag --version
        switch $tool
            case tmux
                set flag -V
            case git gcc g++ clang clang++ cmake python python3 bash fish node npm bun \
                rustc cargo nvim rg fd fzf curl mise uv ruff ty opencode chezmoi
            case '*'
                printf '%-16s %-12s %s\n' "$tool" UNKNOWN 请添加查询规则
                continue
        end
        if not command -q -- "$tool"
            printf '%-16s %-12s %s\n' "$tool" NOT_FOUND -
            continue
        end

        set -l output (command $tool $flag </dev/null 2>&1)
        set -l rc $status
        set -l lines (string replace -ra '\x1b\[[0-9;]*m' '' -- $output | string trim | string match -r '.+')
        set -l state OK
        if test $rc -ne 0
            set state "ERROR($rc)"
        else if not set -q lines[1]
            set state EMPTY
        end
        set -q lines[1]; or set lines -
        printf '%-16s %-12s %s\n' "$tool" "$state" "$lines[1]"
    end
end
