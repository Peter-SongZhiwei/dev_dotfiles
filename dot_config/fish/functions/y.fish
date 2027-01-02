function y --wraps yazi --description 'Change directory on leaving Yazi'
    set -l tmp (mktemp -t yazi-cwd.XXXXXX)
    or return
    command yazi $argv --cwd-file="$tmp"
    set -l result $status
    set -l cwd (string collect <"$tmp")
    command rm -f -- "$tmp"
    if test -d "$cwd"; and test "$cwd" != "$PWD"
        builtin cd -- "$cwd"
    else
        return $result
    end
end
