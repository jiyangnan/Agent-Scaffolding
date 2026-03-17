# Agent Scaffolding - AI Agent 记忆系统脚手架

> 让任何 Agent 在 30 分钟内拥有完整的记忆系统和工具链

## 这是什么？

一套完整的 AI Agent 记忆系统解决方案，包含：

- 📁 **7 个核心文件架构** - 清晰的职责分工
- 🧠 **三层记忆模型** - Episodic → Semantic → Rules
- 🔧 **完整工具链** - 搜索、抓取、语音转录
- ⚙️ **自动化维护** - Heartbeat + 瘦身机制
- 📚 **最佳实践** - 踩过的坑 + 成功公式

## 快速开始

### 方式一：一键安装（推荐）

```bash
# 1. 克隆仓库
git clone https://github.com/yourusername/Agent-Scaffolding.git
cd Agent-Scaffolding

# 2. 运行安装脚本
bash scripts/install.sh

# 3. 重启 Agent
# 完成！
```

### 方式二：手动安装

```bash
# 1. 复制核心文件到 Agent 工作区
cp templates/*.md ~/.openclaw/workspace/

# 2. 创建记忆目录
mkdir -p ~/.openclaw/workspace/memory/{episodic,semantic,rules}

# 3. 安装工具链
bash scripts/install-tools.sh

# 4. 配置 Heartbeat
# 将 HEARTBEAT.md 内容合并到你的 HEARTBEAT.md
```

## 核心架构

### 7 个核心文件

```
workspace/
├── AGENTS.md      # 怎么工作（启动规则、工作流程）
├── SOUL.md        # 我是谁（人格、原则、安全红线）
├── USER.md        # 我服务谁（用户画像、偏好）
├── TOOLS.md       # 怎么操作（工具手册）
├── MEMORY.md      # 我记得什么（长期记忆索引，<100行）
├── ERRORS.md      # 我在哪里失败过（错误记录）
└── SHARED.md      # 团队共识（多 Agent 共享知识）
```

### 三层记忆架构

```
memory/
├── episodic/          # 情景记忆（发生了什么）
│   └── YYYY-MM-DD.md
├── semantic/          # 语义记忆（学到了什么）
│   └── [主题].md
└── rules/             # 强制规则（不再犯错）
    └── 强制规则_[领域].md
```

## 核心特性

### 1. 记忆自动整理（Heartbeat）

- **每 6 小时**自动整理记忆
- **7 种分类**：项目决策、技术配置、踩坑记录、通用知识、强制规则、工具更新、用户画像
- **自动提炼**：episodic → semantic → rules

### 2. MEMORY.md 自动瘦身

- **阈值**：超过 200 行自动触发
- **目标**：控制在 100 行以内
- **机制**：详细内容迁移到 semantic/，MEMORY.md 只保留索引

### 3. 搜索决策树

```
需要 JS/登录？
├── 是 → Browser (Playwright)
└── 否 → Exa 搜索 → 失败切换 → Browser 兜底
```

### 4. 强制规则系统

**🔴 致命错误（必须避免）**：
1. 写入文件永远用 `edit` 追加，绝不用 `write` 覆盖
2. 永远不要自己执行 `openclaw gateway restart`
3. 第三方插件涉及修改配置时，一律停止并汇报
4. 只使用官方文档中明确支持的配置项

## 工具链

### 已配置工具

| 工具 | 用途 | 状态 |
|------|------|------|
| Agent Reach | 全网搜索、Reddit 抓取、Twitter 搜索 | ✅ |
| Browser (Playwright) | Twitter 操作、需要登录的页面 | ✅ |
| Rube MCP | 私有 Notion 访问 | ✅ |
| faster-whisper | 语音转录（本地运行） | ✅ |
| gh CLI | GitHub 操作 | ✅ |

### 搜索方案对比

| 场景 | 首选 | 备选 |
|------|------|------|
| 全网搜索 | Exa | web_search |
| Reddit | Exa site:reddit.com | Browser |
| Twitter | xreach | Browser |
| GitHub | gh CLI | Browser |
| 微信文章 | Agent Reach | - |

## 文件说明

### 核心文件

- `AGENTS.md` - Agent 启动规则和工作流程
- `SOUL.md` - 核心身份、原则、安全红线
- `USER.md` - 用户画像、偏好、团队架构
- `TOOLS.md` - 工具配置和使用说明
- `MEMORY.md` - 长期记忆索引（<100 行）
- `ERRORS.md` - 错误记录和避坑指南
- `SHARED.md` - 搜索决策树和团队共享知识

### 自动化文件

- `HEARTBEAT.md` - Heartbeat 任务配置
- `memory/heartbeat-state.json` - 状态跟踪

### 模板文件

- `templates/task-plan-template.md` - 复杂任务计划模板
- `templates/error-template.md` - 错误记录模板

## 最佳实践

### 1. 记忆写入规则

```markdown
⚠️ 一个信息只存一个地方
⚠️ 写入已有文件永远用 edit 追加
⚠️ MEMORY.md 是索引，不是仓库
```

### 2. 搜索优先级

```
1. 先判断是否需要 JS/登录
2. 优先用最简单的工具（Exa > Browser）
3. 失败自动切换备选方案
4. 记录成功率和失败原因
```

### 3. 错误处理

```markdown
1. 踩坑 → 立即记录到 ERRORS.md
2. 提炼 → 归类为 Critical/Major/Minor
3. 预防 → 写入强制规则
4. 共享 → 更新 SHARED.md
```

## 目录结构

```
Agent-Scaffolding/
├── README.md                   # 本文件
├── SKILL.md                    # 核心技能定义
├── templates/                  # 模板文件
│   ├── AGENTS.md
│   ├── SOUL.md
│   ├── USER.md
│   ├── TOOLS.md
│   ├── MEMORY.md
│   ├── ERRORS.md
│   ├── SHARED.md
│   ├── HEARTBEAT.md
│   └── task-plan-template.md
├── scripts/                    # 安装脚本
│   ├── install.sh
│   ├── install-tools.sh
│   └── setup-memory.sh
├── examples/                   # 示例文件
│   ├── example-episodic.md
│   ├── example-semantic.md
│   └── example-rules.md
└── docs/                       # 详细文档
    ├── ARCHITECTURE.md
    ├── TOOLS.md
    └── FAQ.md
```

## 适用场景

- ✅ 新 Agent 快速启动
- ✅ 现有 Agent 能力升级
- ✅ 团队 Agent 标准化
- ✅ 记忆系统迁移

## 贡献

欢迎提交 Issue 和 Pull Request！

## 许可证

MIT

---

**让每个 Agent 都拥有完美的记忆系统！** 🚀
