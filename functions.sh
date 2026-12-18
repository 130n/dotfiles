# Custom bash functions
unset-foundry () {
    unset CLAUDE_CODE_USE_FOUNDRY ANTHROPIC_FOUNDRY_RESOURCE ANTHROPIC_FOUNDRY_BASE_URL ANTHROPIC_FOUNDRY_API_KEY ANTHROPIC_MODEL
}

# Update node/npm/npx symlinks in ~/.local/bin to current nvm version
update-node-links() {
    local node_path=$(which node 2>/dev/null)
    if [[ -z "$node_path" ]]; then
        echo "Error: node not found. Is nvm loaded?"
        return 1
    fi

    local bin_dir=$(dirname "$node_path")
    mkdir -p ~/.local/bin

    ln -sf "$bin_dir/node" ~/.local/bin/node
    ln -sf "$bin_dir/npm" ~/.local/bin/npm
    ln -sf "$bin_dir/npx" ~/.local/bin/npx

    echo "Updated symlinks to: $bin_dir"
    ls -la ~/.local/bin/{node,npm,npx}
}

# Git push, then print the Azure DevOps "create PR" link for the branch
git-pushpr() {
    git push "$@" || return

    local BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
    local REMOTE_URL=$(git remote get-url origin 2>/dev/null)
    local ORG PROJECT REPO

    if [[ $REMOTE_URL =~ git@ssh\.dev\.azure\.com:v3/([^/]+)/([^/]+)/([^/]+) ]]; then
        ORG="${match[1]}" PROJECT="${match[2]}" REPO="${match[3]}"
    elif [[ $REMOTE_URL =~ https://dev\.azure\.com/([^/]+)/([^/]+)/_git/(.+) ]]; then
        ORG="${match[1]}" PROJECT="${match[2]}" REPO="${match[3]}"
    fi

    if [ -n "$ORG" ] && [ -n "$PROJECT" ] && [ -n "$REPO" ]; then
        echo ""
        echo "Pushed. Create PR: https://dev.azure.com/${ORG}/${PROJECT}/_git/${REPO}/pullrequestcreate?sourceRef=${BRANCH}&targetRef=dev"
        echo ""
    fi
}
