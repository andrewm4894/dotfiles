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
