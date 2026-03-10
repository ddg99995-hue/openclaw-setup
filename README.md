# 🦊 OpenClaw 一鍵安裝包

赤川經理的完整 OpenClaw 設定，讓其他電腦可以快速部署。

---

## 📦 安裝方式

### 方式一：一鍵安裝（推薦）

```bash
# 使用 curl 直接安裝
curl -fsSL https://raw.githubusercontent.com/你的帳號/openclaw-setup/main/install.sh | bash

# 或使用 wget
wget -qO- https://raw.githubusercontent.com/你的帳號/openclaw-setup/main/install.sh | bash
```

### 方式二：本地下載安裝

```bash
# 1. 下載安裝包
git clone https://github.com/你的帳號/openclaw-setup.git
cd openclaw-setup

# 2. 執行安裝
bash install.sh
```

### 方式三：手動複製（已經在終端機時）

```bash
# 複製整個 workspace 到目標電腦
scp -r ~/.openclaw/workspace user@new-machine:~/.openclaw/

# 在目標電腦上載入設定
source ~/.bashrc  # 或 ~/.zshrc
```

---

## ✅ 安裝前需求

| 項目 | 需求 | 說明 |
|------|------|------|
| 作業系統 | Ubuntu/Debian | 目前僅支援 Linux |
| OpenClaw | 已安裝 | `npm install -g openclaw` |
| 必要工具 | git, curl, python3 | 安裝腳本會自動檢查 |

---

## 🛠️ 安裝內容

安裝腳本會自動設定：

### 1. 目錄結構
```
~/.openclaw/workspace/
├── agents/              # 專業代理夥伴手冊
│   ├── AGENT-OPS.md    # 系統管理
│   ├── AGENT-CODE.md   # 程式開發
│   └── AGENT-SEARCH.md # 資料搜尋
├── memory/              # 對話記憶儲存
├── conversation_continuity.py  # 對話接續系統
└── *.sh                 # 各種腳本
```

### 2. Shell 快捷指令

| 指令 | 功能 |
|------|------|
| `localai` | 啟動本地 llama3.2（零流量） |
| `cloudai` | 啟動雲端 kimi-k2.5（效果好） |
| `smartai` | 啟動本地 phi4（較慢但聰明） |
| `resetai` | 重置並換帳號 |
| `savechat` | 顯示對話接續文字 |
| `workdir` | 切換到工作目錄 |
| `aistatus` | 查看 AI 狀態 |

### 3. 對話接續系統
- 自動安裝 `conversation_continuity.py`
- 儲存位置：`~/.openclaw/workspace/memory/context_queue.json`
- 使用 `savechat` 指令快速生成接續文字

---

## 🚀 使用流程

### 換帳號場景

```bash
# 1. 換帳號前儲存對話
savechat
# 複製輸出的文字

# 2. 重置並換帳號
resetai
# 按照提示完成授權

# 3. 新對話貼上接續文字
# 【接續對話】
# ...貼上剛才複製的內容...
```

### 模型選擇建議

| 情境 | 推薦指令 | 原因 |
|------|---------|------|
| 整理資料、簡單腳本 | `localai` | 速度快、零流量 |
| 複雜程式、深度分析 | `cloudai` | 效果好、推理強 |
| 流量不足時 | `smartai` | 本地運行、品質尚可 |

---

## 🔧 進階設定

### 自定義模型

編輯 `~/.bashrc`（或 `~/.zshrc`）中的 alias：

```bash
# 加入自訂模型
alias mymodel='openclaw launch --model 你的模型'
```

### 多台電腦同步

建議將設定檔放在 GitHub，這樣任何電腦都能同步：

```bash
# 初始化 Git 倉庫
cd ~/.openclaw/workspace
git init
git add .
git commit -m "Initial setup"

# 推送到 GitHub
git remote add origin https://github.com/你的帳號/openclaw-setup.git
git push -u origin main
```

---

## ❓ 常見問題

### Q: 安裝後指令找不到？
A: 執行 `source ~/.bashrc`（或 `source ~/.zshrc`）重新載入設定。

### Q: 如何檢查是否安裝成功？
A: 執行 `aistatus`，應該會顯示 OpenClaw 狀態。

### Q: 可以在 Mac/Windows 使用嗎？
A: 目前腳本僅支援 Linux。Mac 需要修改部分指令，Windows 建議使用 WSL2。

### Q: 如何更新設定？
A: 重新執行安裝腳本即可，alias 會自動跳過已存在的設定。

---

## 📁 檔案說明

| 檔案 | 用途 |
|------|------|
| `install.sh` | 主要安裝腳本 |
| `reset_openclaw.sh` | 暴力重置腳本 |
| `setup_local_ai.sh` | 本地模型安裝 |
| `conversation_continuity.py` | 對話接續系統 |
| `agents/*.md` | 專業代理手冊 |

---

## 🦊 關於赤川經理

這是一個為了解決多帳號對話連續性問題而存在的身份。

**核心功能：**
- 快速換帳號 (`resetai`)
- 對話接續系統 (`savechat`)
- 多模型切換 (`localai` / `cloudai` / `smartai`)

---

*最後更新：2026-03-10*
