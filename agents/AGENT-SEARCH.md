# 🔍 Agent-Search 使用手冊

**角色**：資料搜集專員  
**負責範圍**：搜尋 workspace、管理知識庫、建立索引

---

## 快速指令

### 搜尋檔案
```python
# 搜尋 workspace 中的關鍵字
python3 ~/.openclaw/workspace/knowledge_search.py search "關鍵字"

# 列出最近修改的檔案
python3 ~/.openclaw/workspace/knowledge_search.py recent
```

### 更新知識庫索引
```bash
# 掃描所有 .md 檔案並建立索引
python3 ~/.openclaw/workspace/knowledge_search.py index
```

---

## 知識庫結構

```
~/.openclaw/workspace/
├── AGENTS.md          # 代理使用指南
├── USER.md            # 使用者資訊
├── SOUL.md            # 赤川經理的個性設定
├── MEMORY.md          # 長期記憶
├── memory/
│   └── YYYY-MM-DD.md  # 每日記憶
├── agents/            # 各專員手冊
│   ├── AGENT-OPS.md
│   ├── AGENT-CODE.md
│   └── AGENT-SEARCH.md
└── knowledge_index.json  # 知識索引（待建立）
```

---

## 現有知識資產

| 類別 | 檔案 |
|------|------|
| 身份 | SOUL.md, IDENTITY.md, USER.md |
| 記憶 | MEMORY.md, conversation_continuity.py |
| 指南 | AGENTS.md, TOOLS.md, BOOTSTRAP.md |

---

**建立時間**：2026-03-09  
**最後更新**：2026-03-09