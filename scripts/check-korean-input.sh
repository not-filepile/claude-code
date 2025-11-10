#!/bin/bash

# Korean Input Environment Checker for Claude Code
# This script checks if your environment is properly configured for Korean input

echo "🔍 Checking Korean Input Configuration for Claude Code"
echo "=================================================="
echo ""

# Check Node.js version
echo "📦 Node.js Version:"
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo "   ✅ $NODE_VERSION"

    # Check if version is 18 or higher
    MAJOR_VERSION=$(echo $NODE_VERSION | cut -d'v' -f2 | cut -d'.' -f1)
    if [ "$MAJOR_VERSION" -lt 18 ]; then
        echo "   ⚠️  Warning: Node.js 18+ recommended for best IME support"
    fi
else
    echo "   ❌ Node.js not found"
fi
echo ""

# Check Claude Code installation
echo "🤖 Claude Code:"
if command -v claude &> /dev/null; then
    CLAUDE_VERSION=$(claude --version 2>/dev/null || echo "installed")
    echo "   ✅ $CLAUDE_VERSION"
else
    echo "   ❌ Claude Code not found. Install with: npm install -g @anthropic-ai/claude-code"
fi
echo ""

# Check locale settings
echo "🌏 Locale Configuration:"
LOCALE_OUTPUT=$(locale 2>/dev/null)
if echo "$LOCALE_OUTPUT" | grep -q "UTF-8"; then
    echo "   ✅ UTF-8 encoding detected"
else
    echo "   ⚠️  UTF-8 encoding not detected"
fi

if echo "$LOCALE_OUTPUT" | grep -q "ko_KR"; then
    echo "   ✅ Korean locale detected"
else
    echo "   ℹ️  Korean locale not set (optional, but recommended)"
fi

echo ""
echo "   Current LANG: ${LANG:-not set}"
echo "   Current LC_ALL: ${LC_ALL:-not set}"
echo ""

# Check TERM setting
echo "🖥️  Terminal Configuration:"
echo "   TERM: ${TERM:-not set}"
if [ "$TERM" = "xterm-256color" ] || [ "$TERM" = "screen-256color" ]; then
    echo "   ✅ Good terminal type for IME support"
else
    echo "   ℹ️  Consider setting TERM=xterm-256color"
fi
echo ""

# Check inputrc
echo "⌨️  Readline Configuration:"
if [ -f ~/.inputrc ]; then
    echo "   ✅ ~/.inputrc exists"
    if grep -q "set input-meta on" ~/.inputrc && grep -q "set output-meta on" ~/.inputrc; then
        echo "   ✅ UTF-8 meta settings configured"
    else
        echo "   ⚠️  UTF-8 meta settings not found in ~/.inputrc"
    fi
else
    echo "   ℹ️  ~/.inputrc not found (optional)"
fi
echo ""

# Recommendations
echo "📋 Recommendations:"
echo ""

NEEDS_FIX=0

if [ "${MAJOR_VERSION:-0}" -lt 18 ]; then
    echo "   1. Update Node.js to version 18 or higher"
    NEEDS_FIX=1
fi

if ! echo "$LOCALE_OUTPUT" | grep -q "UTF-8"; then
    echo "   2. Set UTF-8 locale:"
    echo "      export LANG=ko_KR.UTF-8"
    echo "      export LC_ALL=ko_KR.UTF-8"
    echo "      Add these to your ~/.bashrc or ~/.zshrc"
    NEEDS_FIX=1
fi

if [ ! -f ~/.inputrc ] || ! grep -q "set input-meta on" ~/.inputrc 2>/dev/null; then
    echo "   3. Configure ~/.inputrc for better UTF-8 support:"
    echo "      echo 'set input-meta on' >> ~/.inputrc"
    echo "      echo 'set output-meta on' >> ~/.inputrc"
    echo "      echo 'set convert-meta off' >> ~/.inputrc"
    NEEDS_FIX=1
fi

if [ $NEEDS_FIX -eq 0 ]; then
    echo "   ✅ Your environment looks good for Korean input!"
    echo ""
    echo "   If you're still experiencing issues:"
    echo "   - Make sure you're using a recommended terminal (iTerm2, Windows Terminal, GNOME Terminal)"
    echo "   - Try restarting your terminal"
    echo "   - Update Claude Code: npm update -g @anthropic-ai/claude-code"
fi

echo ""
echo "=================================================="
echo "📚 For more information, see: docs/KOREAN_INPUT_FIX.md"
echo "🐛 Report issues: Use /bug in Claude Code or visit"
echo "   https://github.com/anthropics/claude-code/issues"
