# ZTE Linux Bash Tab completion using fzf-tab-completion (loaded by ~/.bashrc).
# Keeps Readline's fast typing/Enter while rendering a self-clearing dynamic
# candidate list below the prompt, with Enter executing directly.

# Match the eza Catppuccin Mocha palette for Readline's colored-stats / colored-completion-prefix.
export LS_COLORS="\
fi=38;2;205;214;244:di=38;2;137;180;250:st=38;2;137;180;250:ln=38;2;137;180;250:ex=38;2;166;227;161:\
pi=38;2;186;194;222:so=1;38;2;203;166;247:bd=38;2;235;160;172:cd=38;2;235;160;172:or=38;2;243;139;168:\
*.png=38;2;249;226;175:*.jpg=38;2;249;226;175:*.jpeg=38;2;249;226;175:\
*.gif=38;2;249;226;175:*.webp=38;2;249;226;175:*.svg=38;2;249;226;175:\
*.mp4=38;2;243;139;168:*.mkv=38;2;243;139;168:*.mov=38;2;243;139;168:\
*.webm=38;2;243;139;168:*.ogv=38;2;243;139;168:*.m2ts=38;2;243;139;168:\
*.mp3=38;2;166;227;161:*.m4a=38;2;166;227;161:*.ogg=38;2;166;227;161:\
*.flac=38;2;148;226;213:*.alac=38;2;148;226;213:*.wav=38;2;148;226;213:\
*.asc=38;2;127;132;156:*.enc=38;2;127;132;156:*.p12=38;2;127;132;156:\
*.pdf=38;2;205;214;244:*.doc=38;2;205;214;244:*.docx=38;2;205;214;244:*.dvi=38;2;205;214;244:\
*.zip=38;2;245;194;231:*.gz=38;2;245;194;231:*.tgz=38;2;245;194;231:*.tar=38;2;245;194;231:\
*.bz2=38;2;245;194;231:*.xz=38;2;245;194;231:*.zst=38;2;245;194;231:*.7z=38;2;245;194;231:*.Z=38;2;245;194;231:\
*.tmp=38;2;235;160;172:*.swp=38;2;235;160;172:*~=38;2;235;160;172:\
*.class=38;2;116;199;236:*.o=38;2;116;199;236:*.pyc=38;2;116;199;236:*.so=38;2;116;199;236:*.dylib=38;2;116;199;236:\
*.c=38;2;137;180;250:*.h=38;2;137;180;250:*.cpp=38;2;137;180;250:*.go=38;2;137;180;250:*.rs=38;2;137;180;250:\
*.py=38;2;137;180;250:*.sh=38;2;137;180;250:*.js=38;2;137;180;250:*.ts=38;2;137;180;250:*.java=38;2;137;180;250"

# Disable Readline's Esc-Esc / Esc-Esc-Esc completion so repeated Esc never dumps candidates into scrollback.
bind -r '\e\e'
bind -r '\e\e\e'

_fzf_tab_script="${XDG_DATA_HOME:-$HOME/.local/share}/fzf-tab-completion/fzf-bash-completion.sh"
[[ -r $_fzf_tab_script ]] || _fzf_tab_script="$HOME/.local/share/fzf-tab-completion/fzf-bash-completion.sh"
if [[ ! -r $_fzf_tab_script ]]; then
    unset _fzf_tab_script
    return 0
fi

source -- "$_fzf_tab_script"
unset _fzf_tab_script

_fzf_bash_completion_loading_msg() { :; }
export FZF_TMUX_HEIGHT='40%'
export FZF_COMPLETION_OPTS='--height ~40% --layout=reverse --info=inline --cycle --bind=tab:down,btab:up,right:accept,ctrl-q:abort'
export FZF_TAB_COMPLETION_PROMPT='❯ '

# Override upstream selector so Enter sets _fzf_tab_exec=1 (direct execute)
# while Right-arrow inserts without executing and single matches never auto-run.
_fzf_bash_completion_selector() {
    local fzf default_height lines=() REPLY out key sel
    fzf="$(__fzfcmd 2>/dev/null || echo fzf)"
    default_height="${FZF_TMUX_HEIGHT:-40%}"

    while (( ${#lines[@]} < 2 )); do
        if IFS= read -r; then
            lines+=( "$REPLY" )
        elif (( ${#lines[@]} == 1 )); then
            printf '%s\n' "${lines[0]}" | cut -d "$_FZF_COMPLETION_SEP" -f1
            return 0
        else
            return 1
        fi
    done

    out=$(
        ( printf '%s\n' "${lines[@]}"; cat ) | \
        FZF_DEFAULT_OPTS="--height $default_height --reverse $FZF_DEFAULT_OPTS $FZF_COMPLETION_OPTS" \
            "$fzf" -1 -0 --expect=enter \
            --prompt "${FZF_TAB_COMPLETION_PROMPT:-> }$line" \
            --nth=2 --with-nth=2,3 -d "$_FZF_COMPLETION_SEP" --ansi
    ) || return $?

    [[ $out == *$'\n'* ]] || return 1
    key=${out%%$'\n'*}
    sel=${out#*$'\n'}
    [[ -n $sel ]] || return 1

    if [[ $key == enter ]]; then
        printf '_fzf_tab_exec=1\n' >&"${__evaled}"
    fi
    printf '%s\n' "$sel" | cut -d "$_FZF_COMPLETION_SEP" -f1
}

_fzf_bash_completion_with_exec() {
    local _fzf_tab_exec=0
    fzf_bash_completion "$@"
    if (( _fzf_tab_exec )); then
        bind '"\e[0n": accept-line'
        builtin printf '\e[5n' >/dev/tty
    fi
}

bind -x '"\t": _fzf_bash_completion_with_exec'
