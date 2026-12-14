# Loaded by ~/.bashrc after mise selects fzf and before ble-attach.
if command -v fzf >/dev/null 2>&1; then
    ble-import -d integration/fzf-completion
    # The ble.sh integration binds Ctrl-T even when FZF_CTRL_T_COMMAND is empty.
    ble-import -d -C 'ble-bind -m emacs -f C-t transpose-chars' integration/fzf-key-bindings
fi

# Match Readline: no audible bell for editing errors or unbound keys (e.g. repeated Esc).
bleopt edit_bell= decode_error_kseq_abell=

# Disable [ble: exit N], [ble: EOF], [ble: elapsed ...], and [ble: exit] markers
# (Starship already indicates non-zero exit status and command duration).
bleopt exec_errexit_mark= exec_elapsed_mark= exec_exit_mark= prompt_eol_mark=

# Keep the command line plain and trim unused syntax/completion overhead.
bleopt highlight_syntax= highlight_filename= highlight_variable=
bleopt edit_magic_accept=
bleopt complete_auto_complete= complete_ambiguous= complete_menu_complete_opts=insert-selection
ble-face region_insert=none menu_filter_fixed=none menu_filter_input=none

# Foreground colors copied from the current eza theme, in LS_COLORS format.
bleopt filename_ls_colors="\
fi=38;2;205;214;244:di=38;2;137;180;250:st=38;2;137;180;250:ln=38;2;137;180;250:ex=38;2;166;227;161:\
pi=38;2;186;194;222:so=38;2;186;194;222:bd=38;2;235;160;172:cd=38;2;235;160;172:or=38;2;243;139;168:\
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
ble-face 'menu_complete_selected=fg=#1e1e2e,bg=#cba6f7,bold'
ble-bind -m emacs -f TAB menu-complete
ble-bind -m emacs -f S-TAB 'menu-complete backward'

# Ctrl-Q dismisses the menu; Ctrl-G dismisses it and opens livegrep.
function ble/widget/menu-complete-dismiss {
    ble/widget/menu_complete/cancel
    ble/complete/menu/clear
    if [[ ${1-} == redispatch ]]; then
        ble/decode/widget/redispatch
    fi
}
ble-bind -m menu_complete -f C-q menu-complete-dismiss
ble-bind -m menu_complete -f 'C-x C-g' menu-complete-dismiss
ble-bind -m menu_complete -f C-g 'menu-complete-dismiss redispatch'
