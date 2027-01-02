status is-interactive; or return

alias yank pbcopy
alias vim nvim
alias vi 'nvim --clean'
alias vssh 'nvim ~/.ssh/config'
alias vb 'nvim ~/.bashrc'
alias vba 'nvim ~/.bash_aliases'
alias vbs 'nvim ~/.bash_secrets'
alias vbl 'nvim ~/.bashrc.local'
alias vin 'nvim ~/.inputrc'
alias vsudo 'sudo EDITOR=nvim visudo'
alias vf 'nvim $__fish_config_dir/config.fish'
alias vfa 'nvim $__fish_config_dir/conf.d/30-aliases.fish'
# Starting a new Fish reloads conf.d too; $SHELL may still point to Bash.
function rl
    set -l fish_path (status fish-path)
    exec $fish_path -l
end
alias sb rl
alias sba 'source $__fish_config_dir/conf.d/30-aliases.fish'
alias stmux 'run tmux source-file ~/.config/tmux/tmux.conf'

alias ls 'eza --icons=auto'
alias ll 'eza -l --icons'
alias l ll
alias lm 'eza -l --icons -s modified'
alias la 'll -a'
alias lh 'eza --icons=auto --hyperlink'
alias osr 'run opencode service restart'

function cdws
    set -l root (git rev-parse --show-toplevel 2>/dev/null)
    or begin
        echo '不在 Git 仓库中' >&2
        return 1
    end
    run cd -- "$root"
end

alias gl "run git log --graph --pretty=format:'%C(auto)%h %cd %s%d' --date=short --all"
alias gb 'run git branch -avv'
alias gs 'run git status'
alias grs 'run git reset --soft HEAD^'
alias grh 'run git reset --hard HEAD^'
alias gr 'run git reset'
alias gc 'run git reset --hard HEAD'
alias gspr 'run git stash && git pull --rebase'
alias gsp 'run git stash pop'
alias gclean 'run git reset --hard HEAD && git clean -fd :/'
alias gsync-hard 'run git fetch --prune && git reset --hard "@{u}" && git clean -fd :/'
alias gupdate 'run git reset --hard HEAD && git clean -fd :/ && git pull'
