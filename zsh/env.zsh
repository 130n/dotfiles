# PATH, secrets and tool endpoints

export PATH="$HOME/.local/bin:$HOME/.bun/bin:$PATH"

# Secrets (API keys etc) live untracked in ~/.secrets
[[ -f ~/.secrets ]] && source ~/.secrets

# Claude Code via Azure AI Foundry
export CLAUDE_CODE_USE_FOUNDRY=1
export ANTHROPIC_FOUNDRY_BASE_URL=https://ai-agents-dev-001.services.ai.azure.com/anthropic
export ANTHROPIC_DEFAULT_SONNET_MODEL='claude-sonnet-5-5'
export ANTHROPIC_DEFAULT_HAIKU_MODEL='claude-haiku-5-5'
export ANTHROPIC_DEFAULT_OPUS_MODEL='claude-opus-5-5'
export ANTHROPIC_MODEL=$ANTHROPIC_DEFAULT_OPUS_MODEL

# Map Foundry variables to standard Anthropic variables for Claude Code compatibility
export ANTHROPIC_API_KEY="$ANTHROPIC_FOUNDRY_API_KEY"
export ANTHROPIC_BASE_URL="$ANTHROPIC_FOUNDRY_BASE_URL"

export AZURE_OPENAI_RESOURCE_NAME="ai-agents-dev-001"
export AZURE_OPENAI_API_VERSION="v1"
