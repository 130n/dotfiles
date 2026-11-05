# Make nvm-managed node/pnpm available in non-interactive shells (make, sh, etc.)
# Adds the latest installed node version's bin to PATH without loading full nvm.
if [ -d "$HOME/.nvm/versions/node" ]; then
  _NVM_NODE_DEFAULT=$(ls -1 "$HOME/.nvm/versions/node" | tail -1)
  export PATH="$HOME/.nvm/versions/node/$_NVM_NODE_DEFAULT/bin:$PATH"
  unset _NVM_NODE_DEFAULT
fi
