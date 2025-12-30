#!/bin/bash
set -e

# Install Claude Code
npm install -g @anthropic-ai/claude-code

# Install Python dependencies (add to requirements.txt as needed)
if [ -f requirements.txt ]; then
    pip install -r requirements.txt
fi

echo 'Setup complete! Run: cd ~/oracles && claude'
