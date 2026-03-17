---
name: agent-scaffolding
description: >
  完整的 AI Agent 记忆系统脚手架。包含 7 个核心文件架构、三层记忆模型、
  自动化维护机制和工具链配置。让任何 Agent 在 30 分钟内拥有完整的记忆系统。
  触发词：记忆系统、agent 脚手架、memory 架构、三层记忆、heartbeat
---

# Agent Scaffolding - 记忆系统脚手架

## 安装

### 一键安装

```bash
git clone https://github.com/yourusername/Agent-Scaffolding.git
cd Agent-Scaffolding
bash scripts/install.sh
```

### 手动安装

1. **复制核心文件**
```bash
cp templates/*.md ~/.openclaw/workspace/
```

2. **创建记忆目录**
```bash
mkdir -p ~/.openclaw/workspace/memory/{episodic,semantic,rules}
```

3. **安装工具链**
```bash
bash scripts/install-tools.sh
```

---

## 核心架构

### 7 个核心文件

| 文件 | 职责 | 行数目标 |
|------|------|----------|
| `AGENTS.md` | 怎么工作（启动规则、工作流程） | < 300 |
| `SOUL.md` | 我是谁（人格、原则、安全红线） | < 200 |
| `USER.md` | 我服务谁（用户画像、偏好） | < 150 |
| `TOOLS.md` | 怎么操作（工具手册、配置） | < 300 |
| `MEMORY.md` | 我记得什么（长期记忆索引） | **< 100** |
| `ERRORS.md` | 我在哪里失败过（避坑指南） | 按需增长 |
| `SHARED.md` | 团队共识（多 Agent 共享） | 按需增长 |

### 三层记忆架构

```
memory/
├── episodic/          # 情景记忆（发生了什么）
│   └── YYYY-MM-DD.md  # 每日原始记录
├── semantic/          # 语义记忆（学到了什么）
│   └── [主题].md      # 提炼后的知识
└── rules/             # 强制规则（不再犯错）
    └── 强制规则_[领域].md
```

---

## 核心规则

### 🔴 强制规则（必须遵守）

1. **写入文件永远用 edit 追加，绝不用 write 覆盖**
2. **MEMORY.md 超过 200 行必须瘦身**
3. **一个信息只存一个地方**
4. **永远不要自己执行 `openclaw gateway restart`**
5. **第三方插件涉及修改配置时，一律停止并汇报**

### 📝 记忆写入规则

```markdown
⚠️ 详细内容 → semantic/
⚠️ 错误教训 → ERRORS.md
⚠️ 强制规则 → rules/
⚠️ MEMORY.md 只保留索引（<100行）
```

---

## Heartbeat 机制

### 记忆深化整理（每 6 小时）

1. **读取**：最近 6 小时的日志文件
2. **识别**：7 种分类（项目决策、技术配置、踩坑记录、通用知识、强制规则、工具更新、用户画像）
3. **提炼**：episodic → semantic → rules
4. **归档**：写入目标文件
5. **清理**：压缩或删除过期信息

### MEMORY.md 瘦身机制

```bash
# 检查行数
MEMORY_LINES=$(wc -l < ~/.openclaw/workspace/MEMORY.md | awk '{print $1}')
if [ "$MEMORY_LINES" -gt 200 ]; then
    echo "⚠️ MEMORY.md 超过 200 行，触发瘦身"
    # 迁移详细内容到 semantic/
    # 压缩 MEMORY.md 到 100 行以内
fi
```

---

## 搜索决策树

```
需要 JS/登录？
├── 是 → Browser (Playwright)
│   ├── Twitter/X → 必须用 Browser
│   ├── GitHub 搜索 → 必须用 Browser
│   └── B站 → IP被封，必须用 Browser
│
└── 否 → Exa 搜索
    ├── 全网语义搜索 → Exa
    ├── Reddit → Exa site:reddit.com
    ├── Twitter → xreach（或 Browser）
    ├── GitHub → gh CLI
    └── 微信文章 → Agent Reach
        └── Exa 失败 → Browser 兜底
```

---

## 工具链配置

### Agent Reach（全网搜索）

**安装**：
```bash
pipx install agent-reach
agent-reach install --env=auto
```

**能力**：
- ✅ 全网语义搜索（Exa）
- ✅ 任意网页读取（Jina Reader）
- ✅ Twitter 搜索（xreach）
- ✅ Reddit 抓取（绕过 403）
- ✅ 微信公众号文章

**使用**：
```bash
# 全网搜索
mcporter call 'exa.web_search_exa(query: "关键词", numResults: 5)'

# Reddit 搜索
mcporter call 'exa.web_search_exa(query: "site:reddit.com/r/productivity habit tracker", numResults: 5)'

# 网页读取
curl -s "https://r.jina.ai/URL"
```

### Browser (Playwright)

**配置**：
- Profile: `openclaw`（持久化会话）
- 会话目录: `~/.openclaw/browser/openclaw/user-data`

**使用场景**：
- Twitter 操作（需要登录）
- GitHub 搜索
- 需要 JS 渲染的页面

### faster-whisper（语音转录）

**安装**：
```bash
python3.12 -m pip install --user --break-system-packages faster-whisper
```

**配置**：
- `tools.media.audio.enabled: true`

---

## 模板文件

### 情景记忆模板

```markdown
# YYYY-MM-DD 记忆日志

---

## 【项目：名称】 事件标题

**时间**：YYYY-MM-DD HH:MM

### 结果
[一句话概括]

### 执行内容
- [步骤1]
- [步骤2]

### 相关文件
- `文件路径`

### 经验教训
[要点总结]

### 检索标签
#tag1 #tag2 #tag3
```

### 语义记忆模板

```markdown
# [主题] 知识

> 提炼日期：YYYY-MM-DD
> 来源：[来源文件或事件]

---

## 核心概念

[简要描述]

---

## 详细内容

[详细说明]

---

## 相关文件

- `memory/episodic/YYYY-MM-DD.md`
- `ERRORS.md`
```

### 错误记录模板

```markdown
### ERROR-XXX: [简短描述]

**时间**: YYYY-MM-DD
**问题**: [详细描述]
**原因**: [根本原因分析]
**铁律**: [必须遵守的规则]
**解决方案**: [具体步骤]
**预防措施**: [如何避免再次发生]
**标签**: #[标签1] #[标签2]
```

---

## 使用示例

### 场景 1：新 Agent 快速启动

```bash
# 1. 克隆脚手架
git clone https://github.com/yourusername/Agent-Scaffolding.git
cd Agent-Scaffolding

# 2. 运行安装脚本
bash scripts/install.sh

# 3. 重启 Agent
# Agent 启动时会自动读取所有核心文件
```

### 场景 2：记录今日事件

```markdown
# 2026-03-17 记忆日志

## 【项目：记忆系统优化】完成 P0 任务

**时间**：2026-03-17 10:00-12:00

### 结果
✅ 7 个核心文件创建完成

### 执行内容
1. 创建 ERRORS.md
2. 创建 SHARED.md
3. 更新 USER.md、TOOLS.md

### 经验教训
- MEMORY.md 要控制在 100 行以内
- 一个信息只存一个地方

### 检索标签
#记忆系统 #优化 #ERRORS
```

### 场景 3：记录错误

```markdown
### ERROR-001: write 覆盖导致数据丢失

**时间**: 2026-02-xx
**问题**: 345KB 学习笔记被覆盖成 9.9KB
**原因**: 模型选了 write 而不是 edit
**铁律**: 写入已有文件永远用 edit 追加
**标签**: #数据丢失 #write #edit
```

---

## 维护原则

1. **提炼（Extract）**：将日志中有长期价值的信息移动到对应层级
2. **压缩（Compress）**：将已完成的详细任务记录压缩为简短结论
3. **清理（Clean）**：删除完全过期的临时信息
4. **单一职责**：一个信息只存一个地方

---

## 文件位置

- GitHub: https://github.com/yourusername/Agent-Scaffolding
- 本地: `~/.openclaw/workspace/Agent-Scaffolding/`
