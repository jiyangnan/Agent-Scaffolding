#!/bin/bash
# Agent Scaffolding - 一键安装脚本
# 使用: bash install.sh

set -e

echo "🚀 Agent Scaffolding 安装开始..."
echo ""

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 工作区路径
WORKSPACE="$HOME/.openclaw/workspace"
TEMPLATES_DIR="$(cd "$(dirname "$0")/.." && pwd)/templates"

# 检查工作区是否存在
if [ ! -d "$WORKSPACE" ]; then
    echo -e "${RED}❌ OpenClaw 工作区不存在: $WORKSPACE${NC}"
    echo "请先安装 OpenClaw"
    exit 1
fi

echo -e "${GREEN}✅ 工作区存在: $WORKSPACE${NC}"
echo ""

# 1. 创建记忆目录结构
echo "📁 创建记忆目录结构..."
mkdir -p "$WORKSPACE/memory/episodic"
mkdir -p "$WORKSPACE/memory/semantic"
mkdir -p "$WORKSPACE/memory/rules"
mkdir -p "$WORKSPACE/temp"
mkdir -p "$WORKSPACE/scripts"
echo -e "${GREEN}✅ 记忆目录创建完成${NC}"
echo ""

# 2. 复制核心文件
echo "📄 复制核心文件..."

CORE_FILES=(
    "AGENTS.md"
    "SOUL.md"
    "USER.md"
    "TOOLS.md"
    "MEMORY.md"
    "ERRORS.md"
    "SHARED.md"
    "HEARTBEAT.md"
)

for file in "${CORE_FILES[@]}"; do
    if [ -f "$TEMPLATES_DIR/$file" ]; then
        # 如果文件已存在，备份
        if [ -f "$WORKSPACE/$file" ]; then
            echo -e "${YELLOW}⚠️  $file 已存在，备份为 $file.bak${NC}"
            cp "$WORKSPACE/$file" "$WORKSPACE/$file.bak"
        fi
        cp "$TEMPLATES_DIR/$file" "$WORKSPACE/$file"
        echo -e "${GREEN}✅ $file 已复制${NC}"
    else
        echo -e "${YELLOW}⚠️  模板文件不存在: $file${NC}"
    fi
done
echo ""

# 3. 安装工具链
echo "🔧 安装工具链..."

# 检查 Node.js
if command -v node &> /dev/null; then
    NODE_VERSION=$(node -v)
    echo -e "${GREEN}✅ Node.js 已安装: $NODE_VERSION${NC}"
else
    echo -e "${RED}❌ Node.js 未安装，请先安装 Node.js${NC}"
    exit 1
fi

# 安装 mcporter
if ! command -v mcporter &> /dev/null; then
    echo "安装 mcporter..."
    npm install -g mcporter 2>/dev/null || {
        echo -e "${YELLOW}⚠️  npm 全局安装失败，尝试使用 nvm...${NC}"
        if [ -f "$HOME/.nvm/nvm.sh" ]; then
            source "$HOME/.nvm/nvm.sh"
            npm install -g mcporter
        else
            echo -e "${RED}❌ mcporter 安装失败${NC}"
        fi
    }
fi

if command -v mcporter &> /dev/null; then
    echo -e "${GREEN}✅ mcporter 已安装${NC}"
    
    # 配置 Exa MCP
    echo "配置 Exa MCP..."
    mcporter config add exa https://mcp.exa.ai/mcp 2>/dev/null || true
    echo -e "${GREEN}✅ Exa MCP 已配置${NC}"
fi

# 安装 Agent Reach
if ! command -v agent-reach &> /dev/null; then
    echo "安装 Agent Reach..."
    pipx install agent-reach 2>/dev/null || pip install agent-reach 2>/dev/null || {
        echo -e "${YELLOW}⚠️  Agent Reach 安装失败，请手动安装${NC}"
    }
fi

if command -v agent-reach &> /dev/null; then
    echo -e "${GREEN}✅ Agent Reach 已安装${NC}"
fi

echo ""

# 4. 初始化记忆文件
echo "📝 初始化记忆文件..."

# 创建今日日志文件
TODAY=$(date +%Y-%m-%d)
if [ ! -f "$WORKSPACE/memory/$TODAY.md" ]; then
    cat > "$WORKSPACE/memory/$TODAY.md" << EOF
# $TODAY 记忆日志

---

## 【系统】Agent Scaffolding 安装完成

**时间**：$(date +%H:%M)

### 结果
✅ 记忆系统初始化完成

### 安装内容
- 7 个核心文件
- 三层记忆架构
- 工具链配置

### 检索标签
#安装 #记忆系统 #初始化

---

*由 Agent Scaffolding 自动生成*
EOF
    echo -e "${GREEN}✅ 今日日志文件已创建: memory/$TODAY.md${NC}"
fi

# 创建 heartbeat 状态文件
if [ ! -f "$WORKSPACE/memory/heartbeat-state.json" ]; then
    cat > "$WORKSPACE/memory/heartbeat-state.json" << EOF
{
  "lastMemoryMaintenance": "$(date -u +%Y-%m-%dT%H:%M:%S+00:00)",
  "lastDeepMaintenance": "$(date -u +%Y-%m-%dT%H:%M:%S+00:00)",
  "lastCheck": {
    "episodic": "$(date -u +%Y-%m-%dT%H:%M:%S+00:00)",
    "semantic": "$(date -u +%Y-%m-%dT%H:%M:%S+00:00)",
    "rules": "$(date -u +%Y-%m-%dT%H:%M:%S+00:00)"
  }
}
EOF
    echo -e "${GREEN}✅ Heartbeat 状态文件已创建${NC}"
fi

echo ""

# 5. 完成
echo "========================================="
echo -e "${GREEN}✅ Agent Scaffolding 安装完成！${NC}"
echo "========================================="
echo ""
echo "📍 核心文件位置: $WORKSPACE"
echo "📍 记忆目录: $WORKSPACE/memory/"
echo ""
echo "下一步："
echo "1. 重启你的 Agent"
echo "2. Agent 会自动读取所有核心文件"
echo "3. 开始使用新的记忆系统！"
echo ""
echo "📖 文档: https://github.com/yourusername/Agent-Scaffolding"
echo ""
