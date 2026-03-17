# HEARTBEAT.md

# Keep this file empty (or with only comments) to skip heartbeat API calls.

# Add tasks below when you want the agent to check something periodically.

---

## 记忆深化整理（每6小时执行）

### 触发条件
Heartbeat每6小时执行一次记忆深化整理（一天4次，覆盖工作时段）

### 整理流程

#### 第零步：MEMORY.md 瘦身检查
```bash
MEMORY_LINES=$(wc -l < ~/.openclaw/workspace/MEMORY.md | awk '{print $1}')
if [ "$MEMORY_LINES" -gt 200 ]; then
    echo "⚠️ MEMORY.md 超过 200 行（当前 ${MEMORY_LINES} 行），触发瘦身"
    # 执行瘦身流程
fi
```

#### 第一步：读取最近的日志
读取最近6小时的日志文件 `memory/YYYY-MM-DD.md`

#### 第二步：识别重要信息（7种分类）

| 类型 | 判断标准 | 目标文件 |
|------|----------|----------|
| **项目决策** | 涉及项目方向、架构变更 | `memory/projects.md` |
| **技术配置** | 服务器、API、部署等配置变更 | `memory/infra.md` |
| **踩坑记录** | 错误、失败、踩坑 | `ERRORS.md` |
| **通用知识** | 可复用的方法论、洞察 | `memory/semantic/[主题].md` |
| **强制规则** | 必须遵守的行为约束 | `memory/rules/` |
| **工具更新** | 新工具、新模式 | `SHARED.md` |
| **用户画像** | 偏好、习惯、决策模式 | `USER.md` |

#### 第三步：执行提炼

1. **提取**：从原始日志中提取核心内容
2. **归档**：写入对应的目标文件（使用edit追加）
3. **链接**：在日志中标注已提炼（避免重复处理）
4. **广播**：如更新SHARED.md，通知其他agent

#### 第四步：压缩与清理

- **保留**：跨session有价值的信息、踩过的坑、重要决策
- **压缩**：已完成的详细过程 → 一句话结论
- **删除**：完全过期的临时信息（超过30天的草稿）

---

## MEMORY.md 瘦身机制（每6小时检查）

### 触发条件
每次 Heartbeat 记忆整理时，自动检查 MEMORY.md 行数：

```bash
MEMORY_LINES=$(wc -l < ~/.openclaw/workspace/MEMORY.md | awk '{print $1}')
if [ "$MEMORY_LINES" -gt 200 ]; then
    echo "⚠️ MEMORY.md 超过 200 行（当前 ${MEMORY_LINES} 行），触发瘦身"
    # 执行瘦身流程
fi
```

### 瘦身流程

#### 第一步：识别可迁移内容
扫描 MEMORY.md，识别以下类型的内容：
- 详细的技术细节 → 迁移到 `memory/semantic/[主题].md`
- 完整的经验总结 → 迁移到 `memory/semantic/[主题].md`
- 具体的配置说明 → 迁移到 `TOOLS.md` 或 `memory/infra.md`
- 错误和踩坑 → 迁移到 `ERRORS.md`

#### 第二步：执行迁移
1. 创建目标文件（如果不存在）
2. 将详细内容迁移到目标文件
3. 在 MEMORY.md 中保留简要索引 + 链接

#### 第三步：压缩 MEMORY.md
- 保留：角色定位、用户偏好、团队架构、项目进展（简要）、核心工具链（简要）、强制规则（简要）、记忆导航
- 删除：详细的技术细节、完整的经验总结、具体的配置说明
- 目标：控制在 100 行以内

### 瘦身原则

1. **索引不是仓库**：MEMORY.md 是导航，不是存储
2. **分层存储**：详细内容应该在 episodic/semantic/rules/ 中
3. **单一职责**：一个信息只存一个地方
4. **保持简洁**：索引文件控制在 100 行以内

---

## 深度记忆维护（每周执行）

检查 `memory/heartbeat-state.json` 中的 `lastDeepMaintenance` 字段。

如果距今超过 7 天，执行以下深度维护：

1. 回顾过去7天的episodic记忆
2. 识别跨事件的模式和洞察
3. 提炼到semantic/和rules/
4. 检查MEMORY.md是否需要更新（控制在100行以内）
5. 更新 `memory/heartbeat-state.json` 中的 `lastDeepMaintenance`
