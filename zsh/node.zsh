# nvm - lazy loaded for faster shell startup (non-interactive shells get node via ~/.zshenv)
export NVM_DIR="$HOME/.nvm"
nvm() {
  unset -f nvm node npm npx pnpm corepack
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  nvm "$@"
}
node() { nvm use default >/dev/null 2>&1; command node "$@"; }
npm() { nvm use default >/dev/null 2>&1; command npm "$@"; }
npx() { nvm use default >/dev/null 2>&1; command npx "$@"; }
pnpm() { nvm use default >/dev/null 2>&1; command pnpm "$@"; }
corepack() { nvm use default >/dev/null 2>&1; command corepack "$@"; }
