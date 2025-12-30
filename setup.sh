#!/bin/bash
set -e

# Install Claude Code
npm install -g @anthropic-ai/claude-code

# Install Python dependencies (add to requirements.txt as needed)
if [ -f requirements.txt ]; then
    pip install -r requirements.txt
fi

# Configure git credentials if TOKEN is set
if [ -n "$GITHUB_TOKEN" ]; then
    git remote set-url origin https://ikarsh:$GITHUB_TOKEN@github.com/ikarsh/oracles.git
    echo 'Git configured with token'
fi

echo 'Setup complete! Run: claude'
