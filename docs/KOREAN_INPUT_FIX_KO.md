# Claude Code CLI 한글 입력 문제 해결 가이드

## 문제 설명

Claude Code CLI에서 한글을 입력할 때, 글자가 한 번에 입력되지 않고 자음과 모음이 분리되어 나타나거나, 백스페이스가 정상적으로 작동하지 않는 문제가 발생할 수 있습니다.

## 원인

한글 입력은 IME(입력기)를 사용하여 개별 키 입력을 조합해 글자를 만듭니다. 터미널 애플리케이션이 IME 조합 이벤트를 올바르게 처리하지 못하면 한글 입력에 문제가 생깁니다.

## 해결 방법

### 1. 최신 버전으로 업데이트

Claude Code를 최신 버전으로 업데이트하세요. IME 개선 사항이 포함되어 있습니다:

```bash
npm update -g @anthropic-ai/claude-code
```

최근 버전에 포함된 개선사항:
- IME 입력 시 Enter/Tab 키 처리 개선
- CJK 문자 커서 이동 및 렌더링 개선
- 멀티바이트 문자 처리 개선

### 2. 시스템 로케일 설정

시스템 로케일이 올바르게 설정되어 있는지 확인하세요:

**Linux/Mac:**
```bash
export LANG=ko_KR.UTF-8
export LC_ALL=ko_KR.UTF-8
```

영구적으로 적용하려면 `~/.bashrc`, `~/.zshrc`, 또는 `~/.profile`에 추가하세요.

**Windows:**
- 설정 → 시간 및 언어 → 언어
- 한국어가 설치되어 있고 UTF-8 지원이 활성화되어 있는지 확인
- 레거시 cmd.exe 대신 Windows Terminal 사용 권장

### 3. 권장 터미널 에뮬레이터

**Mac:**
- ✅ iTerm2 (권장) - 최고의 IME 지원
- ✅ Terminal.app (macOS 기본) - 양호한 IME 지원
- ⚠️ 오래된 터미널 에뮬레이터는 피하세요

**Windows:**
- ✅ Windows Terminal (권장)
- ✅ WSL2 + Windows Terminal
- ⚠️ cmd.exe와 레거시 콘솔은 피하세요

**Linux:**
- ✅ GNOME Terminal
- ✅ Konsole (KDE)
- ✅ Alacritty (적절한 IME 설정 필요)

### 4. 환경 변수 설정

Claude Code 실행 전 다음 환경 변수를 설정하세요:

```bash
# IME 지원 개선
export TERM=xterm-256color

# Alacritty나 Kitty 사용 시
export GLFW_IM_MODULE=ibus
export GTK_IM_MODULE=ibus
export QT_IM_MODULE=ibus
export XMODIFIERS=@im=ibus
```

### 5. Readline 설정

문제가 지속되면 `~/.inputrc` 파일을 생성하거나 수정하세요:

```bash
# UTF-8 입력 활성화
set input-meta on
set output-meta on
set convert-meta off

# 한글과 함께 더 나은 히스토리 검색
set enable-meta-key on
```

그리고 다시 로드:
```bash
bind -f ~/.inputrc
```

### 6. Node.js 버전

더 나은 유니코드 및 IME 지원을 위해 Node.js 18 이상을 사용하고 있는지 확인하세요:

```bash
node --version  # v18.0.0 이상이어야 함
```

## 테스트

수정 사항을 적용한 후 다음 한글 문구로 테스트하세요:

```
안녕하세요
한글 입력 테스트
클로드 코드
```

입력하는 동안 글자가 제대로 조합되어야 하며, 조합 중 백스페이스가 올바르게 작동해야 합니다.

## 자동 확인 스크립트

환경 설정을 자동으로 확인하려면:

```bash
./scripts/check-korean-input.sh
```

이 스크립트는 한글 입력에 필요한 환경 설정을 확인하고 권장 사항을 제공합니다.

## 알려진 문제

- **문제**: 일부 터미널에서 조합 중 깜빡임이 나타날 수 있음
  - **해결방법**: 위 권장 터미널 에뮬레이터 목록의 터미널 사용

- **문제**: Ctrl+R 히스토리 검색이 한글과 완벽하게 작동하지 않을 수 있음
  - **해결방법**: 화살표 키를 사용하여 히스토리 탐색

## 추가 자료

- [Claude Code 문서](https://docs.anthropic.com/en/docs/claude-code/overview)
- [터미널 IME 지원](https://docs.anthropic.com/en/docs/claude-code/troubleshooting)
- 문제 보고: `/bug` 명령어 또는 [GitHub Issues](https://github.com/anthropics/claude-code/issues)

## 문제 보고

이러한 해결 방법을 시도한 후에도 한글 입력이 작동하지 않으면:

1. Claude Code에서 `/bug` 명령어를 사용하여 문제 보고
2. 다음 정보를 포함:
   - 터미널 에뮬레이터 및 버전
   - 운영 체제 및 버전
   - `locale` 명령어 출력
   - Node.js 버전 (`node --version`)
   - Claude Code 버전 (`claude --version`)

## 버전 히스토리

- v2.0.5: IME 수정 구현
- v1.0.29: CJK 문자 지원 개선
- 이후 버전: 지속적인 개선 사항
