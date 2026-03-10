# 👨‍💻 Agent-Code 使用手冊

**角色**：程式開發專員  
**負責範圍**：寫 code、建立專案骨架、執行測試

---

## 快速指令

### 建立新專案
```python
# 執行這個來建立新專案骨架
python3 ~/.openclaw/workspace/dev_tools.py new_project "專案名稱"
```

### 執行測試
```bash
# Python
cd 專案目錄 && python3 -m pytest

# Node.js
cd 專案目錄 && npm test
```

---

## 開發環境

| 工具 | 版本 | 位置 |
|------|------|------|
| Python | (待檢查) | /usr/bin/python3 |
| pip | (待檢查) | /usr/bin/pip3 |
| Node.js | (待檢查) | (待檢查) |

---

## 專案範本

### Python 專案結構
```
project_name/
├── README.md
├── requirements.txt
├── setup.py
├── src/
│   └── __init__.py
└── tests/
    └── test_basic.py
```

---

## 現有檔案

| 檔案 | 說明 |
|------|------|
| `conversation_continuity.py` | 對話接續系統 |
| `dev_tools.py` | 開發工具（待建立） |

---

**建立時間**：2026-03-09  
**最後更新**：2026-03-09