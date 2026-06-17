# Print version + path for installed dev CLIs
function versions
    for tool in node npm pnpm yarn bun deno brew
        command -q $tool; or continue
        set -l ver ($tool --version 2>/dev/null | string match -rg '([0-9]+\.[0-9.]+)' | head -n1)
        printf '%-6s %-10s %s\n' $tool "$ver" (command -v $tool)
    end
end
