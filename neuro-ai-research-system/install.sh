#!/bin/bash
# Neuro-AI Research System Installer
# 다른 컴퓨터에서 이 시스템을 설정하는 스크립트

set -e

echo "🧑‍🔬 Neuro-AI Research System Installer"
echo "========================================"

# 현재 스크립트 위치 확인
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$SCRIPT_DIR/install"

# 사용자 홈 디렉토리
CLAUDE_DIR="$HOME/.claude"
AGENTS_DIR="$CLAUDE_DIR/agents"

echo ""
echo "📍 Source: $INSTALL_DIR"
echo "📍 Target: $AGENTS_DIR"
echo ""

# .claude/agents 폴더 생성
if [ ! -d "$AGENTS_DIR" ]; then
    echo "📁 Creating $AGENTS_DIR..."
    mkdir -p "$AGENTS_DIR"
fi

# 에이전트 파일 복사
echo "📦 Installing agents..."

AGENTS=(
    "supervisor.md"
    "hypothesis-coordinator.md"
    "reflection-agent.md"
    "ranking-agent.md"
    "forge-coordinator.md"
    "scribe-coordinator.md"
)

for agent in "${AGENTS[@]}"; do
    if [ -f "$INSTALL_DIR/$agent" ]; then
        cp "$INSTALL_DIR/$agent" "$AGENTS_DIR/$agent"
        echo "  ✅ $agent"
    else
        echo "  ⚠️ $agent not found"
    fi
done

# 경로 업데이트 (사용자 홈 디렉토리에 맞게)
echo ""
echo "🔧 Updating paths for your system..."

# macOS/Linux 호환 sed
if [[ "$OSTYPE" == "darwin"* ]]; then
    SED_CMD="sed -i ''"
else
    SED_CMD="sed -i"
fi

# 경로 치환 (ohkyungjin → 현재 사용자)
CURRENT_USER=$(whoami)
for agent in "${AGENTS[@]}"; do
    if [ -f "$AGENTS_DIR/$agent" ]; then
        sed -i.bak "s|/Users/ohkyungjin|$HOME|g" "$AGENTS_DIR/$agent"
        rm -f "$AGENTS_DIR/$agent.bak"
    fi
done

echo "  ✅ Paths updated for user: $CURRENT_USER"

# CLAUDE.md 업데이트 안내
echo ""
echo "📝 Add to your ~/.claude/CLAUDE.md:"
echo ""
cat << 'EOF'
# ===================================================
# AI+Neuroscience Research System
# ===================================================

## 🧑‍🔬 Neuro-AI Research System

### Quick Start
```
@supervisor
[연구 목표를 입력하세요]
```

### Available Agents
- `@supervisor` - 연구 시스템 총괄
- `@hypothesis-coordinator` - 가설 생성/진화
- `@reflection-agent` - 비판적 검토
- `@ranking-agent` - 가설 순위 결정
- `@forge-coordinator` - 코드/실험 구현
- `@scribe-coordinator` - 학술 논문 작성
EOF

echo ""
echo "========================================"
echo "🎉 Installation complete!"
echo ""
echo "Usage:"
echo "  @supervisor"
echo "  [연구 목표를 입력하세요]"
echo ""
