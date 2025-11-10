# Korean Input (한글 입력) Fix for Claude Code CLI

## Problem Description

When using Claude Code CLI, Korean characters may not input correctly - they may appear character-by-character instead of composing properly, or may have issues with backspace and composition.

## Root Cause

Korean input uses an IME (Input Method Editor) that composes characters from individual keystrokes. Terminal applications need to properly handle IME composition events to support Korean input correctly.

## Solutions

### 1. Update to Latest Version

Ensure you're using the latest version of Claude Code, which includes IME improvements:

```bash
npm update -g @anthropic-ai/claude-code
```

Recent versions include:
- IME unintended message submission fixes (Enter/Tab handling)
- Improved CJK character support in cursor navigation
- Better multi-byte character handling

### 2. Set Proper Locale

Ensure your system locale is set correctly:

**Linux/Mac:**
```bash
export LANG=ko_KR.UTF-8
export LC_ALL=ko_KR.UTF-8
```

Add these to your `~/.bashrc`, `~/.zshrc`, or `~/.profile` to make them permanent.

**Windows:**
- Open Settings → Time & Language → Language
- Ensure Korean is installed and UTF-8 support is enabled
- Use Windows Terminal (recommended) instead of legacy cmd.exe

### 3. Terminal Emulator Recommendations

**Mac:**
- ✅ iTerm2 (recommended) - Best IME support
- ✅ Terminal.app (macOS default) - Good IME support
- ⚠️ Avoid older terminal emulators

**Windows:**
- ✅ Windows Terminal (recommended)
- ✅ WSL2 with Windows Terminal
- ⚠️ Avoid cmd.exe and legacy console

**Linux:**
- ✅ GNOME Terminal
- ✅ Konsole (KDE)
- ✅ Alacritty (with proper IME configuration)

### 4. Environment Variables

Set these environment variables before running Claude Code:

```bash
# For better IME support
export TERM=xterm-256color

# If using Alacritty or Kitty
export GLFW_IM_MODULE=ibus
export GTK_IM_MODULE=ibus
export QT_IM_MODULE=ibus
export XMODIFIERS=@im=ibus
```

### 5. Readline Configuration

If issues persist, create or modify `~/.inputrc`:

```bash
# Enable UTF-8 input
set input-meta on
set output-meta on
set convert-meta off

# Better history search with Korean
set enable-meta-key on
```

Then reload:
```bash
bind -f ~/.inputrc
```

### 6. Node.js Version

Ensure you're using Node.js 18 or higher, which has better Unicode and IME support:

```bash
node --version  # Should be v18.0.0 or higher
```

## Testing

After applying fixes, test with these Korean phrases:

```
안녕하세요
한글 입력 테스트
클로드 코드
```

Characters should compose properly as you type, and backspace should work correctly during composition.

## Known Issues

- **Issue**: Some terminals may still show flicker during composition
  - **Workaround**: Use a recommended terminal emulator from the list above

- **Issue**: Ctrl+R history search may not work perfectly with Korean
  - **Workaround**: Use arrow keys to navigate history instead

## Additional Resources

- [Claude Code Documentation](https://docs.anthropic.com/en/docs/claude-code/overview)
- [Terminal IME Support](https://docs.anthropic.com/en/docs/claude-code/troubleshooting)
- Report issues: `/bug` command or [GitHub Issues](https://github.com/anthropics/claude-code/issues)

## Reporting Problems

If Korean input still doesn't work after trying these solutions:

1. Use `/bug` in Claude Code to report the issue
2. Include:
   - Terminal emulator and version
   - Operating system and version
   - Output of `locale` command
   - Node.js version (`node --version`)
   - Claude Code version (`claude --version`)

## Version History

- IME fixes implemented in v2.0.5
- CJK character support improved in v1.0.29
- Continuous improvements in subsequent releases
