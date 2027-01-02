function show_path --description 'Inspect entries in PATH or another colon-separated variable'
    set -l var PATH
    set -q argv[1]; and set var "$argv[1]"
    if not string match -rq '^[a-zA-Z_][a-zA-Z0-9_]*$' -- "$var"; or not set -q $var
        echo "$var 未设置或为空"
        return 1
    end

    printf '\033[1;33m%s\033[0m\n' "$var"
    set -l i 0
    for entry in (string split : -- $$var)
        set i (math $i + 1)
        if test -z "$entry"
            printf '\033[31m%3d  <空字段!>\033[0m\n' $i
        else if test -d "$entry"
            printf '\033[36m%3d  %s\033[0m\n' $i "$entry"
        else
            printf '\033[90m%3d  %s  (不存在)\033[0m\n' $i "$entry"
        end
    end
end
