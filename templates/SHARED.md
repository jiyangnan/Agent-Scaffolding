# SHARED.md - 团队共享知识库

> 所有agent启动时自动读取，中控agent负责维护更新

---

## 搜索决策树

### 核心原则

1. **优先用最简单可靠的工具**
2. **失败自动切换备选方案**
3. **不需要死板的决策树，根据实际情况灵活调整**

---

### 搜索/抓取场景

#### 全网搜索（通用）
```bash
mcporter call 'exa.web_search_exa(query: "关键词", numResults: 5)'
```
**适用**: 任何主题的搜索
**优势**: 免费、无需API key、覆盖全网

#### Reddit 抓取
```bash
# Exa 搜索 Reddit（推荐，绕过403）
mcporter call 'exa.web_search_exa(query: "site:reddit.com 关键词", numResults: 5)'

# JSON API（可能403）
curl -s "https://www.reddit.com/r/SUBREDDIT/hot.json?limit=10"
```

#### Twitter/X 抓取
```bash
# 方案1: xreach（优先）
xreach search "关键词" -n 10 --json

# 方案2: browser（xreach失败时）
browser(action="navigate", profile="openclaw", url="https://x.com/search?q=...")
```

#### GitHub 搜索
```bash
# 方案1: gh CLI（自己的仓库/简单搜索）
gh search repos "关键词" --sort stars --limit 10

# 方案2: browser（复杂搜索/GitHub页面）
browser(action="navigate", url="https://github.com/search?q=...")
```

#### 网页读取（任意URL）
```bash
# 方案1: Jina Reader（优先）
curl -s "https://r.jina.ai/URL"

# 方案2: browser（需要JS渲染/登录时）
browser(action="navigate", url="URL")
```

---

### 失败切换逻辑

```
工具失败？
├── Exa 搜索失败 → 用 browser 搜索
├── Jina 读取失败 → 用 browser
├── xreach 失败 → 用 browser
├── Reddit JSON 403 → 用 Exa 搜索 site:reddit.com
└── gh CLI 失败 → 用 browser
```

---

## 快速决策表

| 我要做什么 | 第一选择 | 备选 |
|------------|----------|------|
| 搜索任何内容 | Exa | browser |
| 抓取Reddit | Exa site:reddit.com | browser |
| 抓取Twitter | xreach | browser |
| 读取网页 | Jina Reader | browser |
| GitHub操作 | gh CLI | browser |
| 微信文章 | Agent Reach | - |
| 私有Notion | Rube MCP | - |
| 语音转录 | faster-whisper | - |

---

## 工具配置速查

### Exa MCP（全网搜索）

**状态**: ✅ 已配置
**使用**:
```bash
mcporter call 'exa.web_search_exa(query: "关键词", numResults: 5)'
```

### Agent Reach（全网搜索）

**安装**:
```bash
pipx install agent-reach
agent-reach install --env=auto
```

### Browser (Playwright)

**Profile**: `openclaw`
**会话目录**: `~/.openclaw/browser/openclaw/user-data`

---

*最后更新: YYYY-MM-DD*
