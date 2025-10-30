#!/bin/bash

set -e

echo "Setting up dotfiles for Codespaces..."

# Install Claude Code
echo "Installing Claude Code..."
curl -fsSL https://raw.githubusercontent.com/anthropics/claude-code/main/scripts/install.sh | sh

# Login to Claude Code using API key from environment
if [ -n "$ANTHROPIC_API_KEY" ]; then
    echo "Logging into Claude Code..."
    echo "$ANTHROPIC_API_KEY" | claude login --api-key
    echo "Claude Code setup complete!"
else
    echo "Warning: ANTHROPIC_API_KEY not found. Please run 'claude login' manually."
fi

# Install OpenAI Codex CLI
echo "Installing OpenAI Codex CLI..."
npm install -g @openai/codex

# Login to Codex (will use ChatGPT account or OPENAI_API_KEY)
if [ -n "$OPENAI_API_KEY" ]; then
    echo "Setting up Codex with API key..."
    export OPENAI_API_KEY="$OPENAI_API_KEY"
    echo "Codex setup complete! API key configured."
else
    echo "Warning: OPENAI_API_KEY not found. Run 'codex' manually to login with ChatGPT account."
fi
