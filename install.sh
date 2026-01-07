#!/bin/bash

# Content Reviewer Installer for Claude Code
# Installs skill and sub-agent to ~/.claude/

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "Installing Content Reviewer for Claude Code..."

# Check if .claude directory exists
if [ ! -d "$CLAUDE_DIR" ]; then
    echo "Error: ~/.claude directory not found. Is Claude Code installed?"
    exit 1
fi

# Create directories if needed
mkdir -p "$CLAUDE_DIR/skills"
mkdir -p "$CLAUDE_DIR/agents"

# Install skill
if [ -d "$CLAUDE_DIR/skills/content-reviewer" ]; then
    echo "Skill already exists. Updating..."
    rm -rf "$CLAUDE_DIR/skills/content-reviewer"
fi
cp -r "$SCRIPT_DIR/skills/content-reviewer" "$CLAUDE_DIR/skills/"
echo "✓ Skill installed to ~/.claude/skills/content-reviewer/"

# Install agent
if [ -f "$CLAUDE_DIR/agents/content-reviewer.md" ]; then
    echo "Agent already exists. Updating..."
    rm "$CLAUDE_DIR/agents/content-reviewer.md"
fi
cp "$SCRIPT_DIR/agents/content-reviewer.md" "$CLAUDE_DIR/agents/"
echo "✓ Agent installed to ~/.claude/agents/content-reviewer.md"

echo ""
echo "Installation complete!"
echo ""
echo "Usage:"
echo "  Skill (interactive):  /content-reviewer"
echo "  Agent (autonomous):   'Use the content-reviewer agent to review [file]'"
