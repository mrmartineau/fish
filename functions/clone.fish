# Clone a GitHub repo, cd into it, open in editor
# Usage: clone owner/repo [extra git-clone flags...]
function clone --description 'Clone a GitHub repo, cd in, open in editor'
    if test (count $argv) -eq 0
        echo "usage: clone <owner/repo> [extra git-clone flags...]" >&2
        return 1
    end
    set -l dir (string replace -r '\.git$' '' (basename $argv[1]))
    gh repo clone $argv[1] -- $argv[2..-1]; or return
    cd $dir; or return
    command -q code; and code .
end
