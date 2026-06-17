alias .. 'cd ..'
alias cd.. 'cd ..'
alias ... 'cd ../..'
alias .... 'cd ../../..'
alias ..... 'cd ../../../..'
alias ls 'eza'
alias lsd 'eza -l' # only directories
alias hosts 'sudo vim /private/etc/hosts'
alias aliases 'vim ~/.config/fish/aliases.fish'
alias cat 'bat'
alias lg 'lazygit'

# GIT STUFF
alias ga 'git add'
alias ga. 'git add .'
alias gaa 'git add --all'

alias gb 'git branch'
alias gcm 'git commit -m '
alias gcma 'git commit --all'
alias gsw 'git switch'
alias g- 'git switch -'
alias gco 'git checkout'
alias gc 'git checkout'
alias gpl 'git pull'
alias gpu 'git push'
# alias gpu '[[ -z $(git config "branch.$(git symbolic-ref --short HEAD).merge") ]] && git push -u origin $(git symbolic-ref --short HEAD) || git push'

alias gpuf 'git push -f'
# alias gr 'git reset'

alias gs 'git status'

alias gst 'git stash'
alias gstp 'git stash pop'
alias gsta 'git stash apply'

alias gap 'git add -p'
alias guns 'git restore --staged'
alias gunc 'git reset --soft HEAD~1'

alias gm 'git merge'
alias gms 'git merge --squash'
alias gam 'git commit --amend --reset-author'
alias grem 'git remote'
alias grv 'git remote -v'
alias grr 'git remote rm'
alias grad 'git remote add'
alias grso 'git remote show origin'
alias grsu 'git remote set-url'    # grsu origin <url>
alias grgu 'git remote get-url'    # grgu origin
alias grmv 'git remote rename'     # grmv old new
alias grp 'git remote prune'       # grp origin  (drop stale remote branches)

# Log
alias gl 'git log'
alias glog 'git log --graph --pretty --abbrev-commit --date=relative --branches'

# Rebasing
alias gr 'git rebase'
alias grdev 'git rebase develop'
alias gra 'git rebase --abort'
alias grc 'git rebase --continue'
alias gri 'git rebase --interactive'
alias grs 'git rebase --skip'

# Fetch
alias gf 'git fetch'
alias gfp 'git fetch --prune'
alias gfa 'git fetch --all'
alias gfap 'git fetch --all --prune'
alias gfch 'git fetch'

alias gd 'git diff'

alias cgbr 'branch feature/'

# Undoing
alias undopush 'git push -f origin HEAD^:main' # Undo a `git push`
alias undocommit 'git reset HEAD~1'
alias undocommitforce 'git reset --hard HEAD~1'

alias standup 'git-standup'

# PRs using GitHub CLI
alias prs 'gh pr ls'
alias prc 'gh pr checkout'

# Nuke the node_modules folder
alias nuke 'rm -rf node_modules'

# Update Ruby gems, Homebrew, npm & their installed packages
alias updatebrew 'brew -v update; brew upgrade --force-bottle; brew cleanup; brew doctor'
alias updateall 'brew_update; npm install npm -g; npm update -g; sudo gem update --system; sudo gem update --no-document'

alias updatenpmglobal 'npm-check -g -u'
alias updatenpm 'npm-check -u'
alias un updatenpm
alias updateyarn 'yarn upgrade-interactive --latest'
alias uy updateyarn
alias updateyarnglobal 'yarn global upgrade-interactive --latest'
alias uyg updateyarnglobal

# https://github.com/lirantal/npq
alias npq="NPQ_PKG_MGR=yarn npq-hero"

alias myip 'curl icanhazip.com'

alias reload 'exec $SHELL -l'

# Recursively delete `.DS_Store` files
alias cleanup_dsstore="find . -name '*.DS_Store' -type f -ls -delete"

alias diskspace_report="df -P -kHl"
alias free_diskspace_report="diskspace_report"

alias python "python3"

alias info "fastfetch"

alias rm='trash'

# eza
alias ll 'eza -l --git'
alias la 'eza -la --git'
alias lt 'eza --tree --level=2'

# bat plain (no line numbers, for piping/copy)
alias catp 'bat -pp'

# git
alias g 'git'
alias gds 'git diff --staged'
alias gca 'git commit --amend --no-edit'
alias gcan 'git commit --amend'
alias gl1 'git log --oneline -20'
alias gsh 'git show'
alias gwip 'git add -A; and git commit -m wip --no-verify'
alias gprune 'git fetch -p; and git branch --merged | grep -vE "\*|main|master" | xargs -r git branch -d'

# gh
alias prv 'gh pr view --web'
alias prcr 'gh pr create --web'

# misc
alias serve 'python3 -m http.server'
alias ports 'lsof -i -P -n | grep LISTEN'
alias showpath 'string join \n $PATH'

# Fish variables — the flags you never remember
#   -U universal (persists across sessions + shells)
#   -g global    (this session, visible to all functions)
#   -x export    (passed to child processes / env var)
#   -e erase
alias setg 'set -gx'   # session env var:    setg KEY value
alias setu 'set -Ux'   # persistent env var: setu KEY value
alias sete 'set -e'    # erase a var:         sete KEY
alias sets 'set -S'    # show var + scopes:   sets KEY
alias setl 'set'       # list all vars
