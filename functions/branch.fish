# Create a new git branch and switch to it
# Usage: branch feature/create-api
function branch --description 'Create a new git branch and switch to it'
    if test (count $argv) -eq 0
        echo "usage: branch <name>" >&2
        return 1
    end
    git switch -c $argv[1]
end
