# Use process-local PATH changes, not persistent universal variables.
fish_add_path --path --append /opt/homebrew/bin /opt/homebrew/sbin
set -gx BUN_INSTALL "$HOME/.bun"
fish_add_path --path "$HOME/.local/share/mise/shims" "$HOME/.opencode/bin" \
    "$BUN_INSTALL/bin" "$HOME/.local/lib/node_modules" "$HOME/bin" "$HOME/.local/bin"

set -gx EDITOR nvim
set -l config_home "$HOME/.config"
if set -q XDG_CONFIG_HOME; and test -n "$XDG_CONFIG_HOME"
    set config_home "$XDG_CONFIG_HOME"
end
if not set -q EZA_CONFIG_DIR; and test -r "$config_home/eza/theme.yml"
    set -gx EZA_CONFIG_DIR "$config_home/eza"
end
if not set -q FZF_DEFAULT_OPTS_FILE; and test -r "$config_home/fzfrc"
    set -gx FZF_DEFAULT_OPTS_FILE "$config_home/fzfrc"
end
set -gx FZF_DEFAULT_OPTS '--height 40% --layout=default --info=inline'
