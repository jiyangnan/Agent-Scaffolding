#!/bin/bash
# Agent Scaffolding - 工具链安装脚本
# 使用: bash scripts/install-tools.sh

set -e

echo "🔧 Agent Scaffolding 工具链安装..."
echo ""

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# 1. 检查 Node.js
echo "📦 检查 Node.js..."
if command -v node &> /dev/null; then
    NODE_VERSION=$(node -v)
    echo -e "${GREEN}✅ Node.js 已安装: $NODE_VERSION${NC}"
else
    echo -e "${RED}❌ Node.js 未安装${NC}"
    echo "请先安装 Node.js: https://nodejs.org/"
    exit 1
fi
echo ""

# 2. 安装 Agent Reach
echo "🌐 安装 Agent Reach..."
if ! command -v agent-reach &> /dev/null; then
    echo "尝试安装 Agent Reach..."
    
    # 尝试 pipx
    if command -v pipx &> /dev/null; then
        pipx install agent-reach
    # 尝试 pip
    elif command -v pip &> /dev/null; then
        pip install --user agent-reach
    else
        echo -e "${YELLOW}⚠️  无法自动安装 Agent Reach${NC}"
        echo "请手动安装: pipx install agent-reach"
    fi
fi

if command -v agent-reach &> /dev/null; then
    echo -e "${GREEN}✅ Agent Reach 已安装${NC}"
    agent-reach --version
else
    echo -e "${YELLOW}⚠️  Agent Reach 未安装（可选）${NC}"
fi
echo ""

# 3. 安装 mcporter + Exa MCP
echo "🔍 安装 mcporter + Exa MCP..."
if ! command -v mcporter &> /dev/null; then
    echo "安装 mcporter..."
    npm install -g mcporter 2>/dev/null || {
        # 如果全局安装失败，尝试使用 nvm
        if [ -f "$HOME/.nvm/nvm.sh" ]; then
            source "$HOME/.nvm/nvm.sh"
            npm install -g mcporter
        else
            echo -e "${YELLOW}⚠️  mcporter 安装失败${NC}"
        fi
    }
fi

if command -v mcporter &> /dev/null; then
    echo -e "${GREEN}✅ mcporter 已安装${NC}"
    
    # 配置 Exa MCP
    echo "配置 Exa MCP..."
    mcporter config add exa https://mcp.exa.ai/mcp 2>/dev/null || true
    echo -e "${GREEN}✅ Exa MCP 已配置${NC}"
else
    echo -e "${YELLOW}⚠️  mcporter 未安装（可选）${NC}"
fi
echo ""

# 4. 安装 faster-whisper
echo "🎤 安装 faster-whisper（语音转录）..."
if ! python3 -c "import faster_whisper" 2>/dev/null; then
    echo "安装 faster-whisper..."
    
    # 尝试 Python 3.12
    if command -v python3.12 &> /dev/null; then
        python3.12 -m pip install --user --break-system-packages faster-whisper
    # 尝试默认 Python3
    elif command -v python3 &> /dev/null; then
        python3 -m pip install --user faster-whisper
    else
        echo -e "${YELLOW}⚠️  faster-whisper 安装失败${NC}"
    fi
fi

if python3 -c "import faster_whisper" 2>/dev/null; then
    echo -e "${GREEN}✅ faster-whisper 已安装${NC}"
else
    echo -e "${YELLOW}⚠️  faster-whisper 未安装（可选）${NC}"
fi
echo ""

# 5. 安装 gh CLI
echo "🐙 检查 GitHub CLI..."
if ! command -v gh &> /dev/null; then
    echo "GitHub CLI 未安装"
    
    if [[ "$OSTYPE" == "darwin"* ]]; then
        echo "macOS 检测到，可以安装: brew install gh"
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        echo "Linux 检测到，可以安装: sudo apt install gh"
    fi
else
    echo -e "${GREEN}✅ GitHub CLI 已安装: $(gh --version | head -1)${NC}"
fi
echo ""

# 6. 完成
echo "========================================="
echo -e "${GREEN}✅ 工具链安装完成！${NC}"
echo "========================================="
echo ""
echo "已安装工具:"
command -v agent-reach &> /dev/null && echo "  ✅ Agent Reach"
command -v mcporter &> /dev/null && echo "  ✅ mcporter + Exa MCP"
python3 -c "import faster_whisper" 2>/dev/null && echo "  ✅ faster-whisper"
command -v gh &> /dev/null && echo "  ✅ GitHub CLI"
echo ""
echo "未安装工具（可选）:"
command -v agent-reach &> /dev/null || echo "  ⏳ Agent Reach"
command -v mcporter &> /dev/null || echo "  ⏳ mcporter"
python3 -c "import faster_whisper" 2>/dev/null || echo "  ⏳ faster-whisper"
command -v gh &> /dev/null || echo "  ⏳ GitHub CLI"
echo ""
