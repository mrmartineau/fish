# Create a directory (and parents) and cd into it
# Usage: md foo/bar/baz
function md --description 'Create a directory and cd into it'
    if test (count $argv) -eq 0
        echo "usage: md <dir>" >&2
        return 1
    end
    mkdir -p $argv[1]; and cd $argv[1]
end
