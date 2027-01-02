function rm_archives --description 'Confirm before removing archives in this directory only'
    # Fish globs preserve filenames and avoid GNU find's -regextype on macOS.
    set -l candidates ./* ./.*
    set -l files
    for file in $candidates
        string match -rqi '\.(tar|zip|gz|gzip|tgz|bz2|tbz|tbz2|xz|txz|zst|tzst|7z|rar|lz|lz4|lzma|lzo|z|cab|arj)$' -- "$file"; or continue
        test -f "$file"; and not test -L "$file"; or continue
        set -a files "$file"
    end
    if not set -q files[1]
        echo '当前目录没有匹配的压缩文件。'
        return 0
    end
    printf '将删除以下 %d 个文件：\n' (count $files)
    printf '  %s\n' (string escape -- $files)
    if gum confirm '确认删除？'
        command rm -v -- $files
    else
        echo '已取消。'
    end
end
