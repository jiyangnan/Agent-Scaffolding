# TOOLS.md - 工具链配置

> 本地工具配置和说明

---

## Agent Reach（全网搜索）

**状态**: ✅ 已安装
**版本**: v1.3.0

**能力**:
- ✅ 全网语义搜索（Exa）
- ✅ 任意网页读取（Jina Reader）
- ✅ Twitter/X 搜索（xreach）
- ✅ Reddit 抓取（绕过 403）
- ✅ 微信公众号文章

**使用**:
```bash
# 全网搜索
mcporter call 'exa.web_search_exa(query: "关键词", numResults: 5)'

# Reddit 搜索
mcporter call 'exa.web_search_exa(query: "site:reddit.com/r/productivity habit tracker", numResults: 5)'

# 网页读取
curl -s "https://r.jina.ai/URL"
```

---

## Browser (Playwright)

**Profile**: `openclaw`
**会话目录**: `~/.openclaw/browser/openclaw/user-data`

**使用场景**:
- 需要 JavaScript 渲染的页面
- 需要登录态的网站
- Twitter 操作

**调用**:
```bash
browser(action="navigate", profile="openclaw", url="https://...")
```

---

## faster-whisper（语音转录）

**安装位置**: `/Users/xxx/Library/Python/3.12/lib/python/site-packages/`
**Python版本**: 3.12
**启用配置**: `tools.media.audio.enabled: true`

**特点**:
- 本地运行，无需 API Key
- 支持中文
- 比openai-whisper更易用（无需ffmpeg）

---

## GitHub CLI (gh)

**状态**: 已安装
**使用场景**:
- 操作自己的 GitHub 仓库
- 查看 issues/PRs
- 管理 GitHub Actions

---

## 搜索决策速查

| 场景 | 首选工具 | 备选 |
|------|----------|------|
| 全网搜索 | Exa | web_search |
| Twitter/X | xreach / Browser | - |
| Reddit | Exa site:reddit.com | Browser |
| GitHub操作 | gh CLI | Browser |
| 网页抓取 | Jina Reader | Browser |

详细决策树见 `SHARED.md`

---

## 文件操作铁律

**关键区别**:
- `write` = 覆盖整个文件内容
- `edit` = 在指定位置追加/修改

**规则**:
```markdown
⚠️ 写入已有文件永远用edit追加，绝不用write覆盖
```

---

*根据你的实际工具链修改此文件*
