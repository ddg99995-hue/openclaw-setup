#!/bin/bash
# OpenClaw 完整安裝腳本
# 用途：一鍵設定 OpenClaw + 赤川經理的工具包
# 執行方式: curl -fsSL https://raw.githubusercontent.com/你的帳號/openclaw-setup/main/install.sh | bash
# 或下載後執行: bash install.sh

set -e

# 顏色定義
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 配置路徑
WORKSPACE_DIR="$HOME/.openclaw/workspace"
MEMORY_DIR="$WORKSPACE_DIR/memory"
AGENTS_DIR="$WORKSPACE_DIR/agents"

echo "========================================"
echo -e "${GREEN}🦊 赤川經理的 OpenClaw 完整設定${NC}"
echo "========================================"
echo ""

# ====================
# 步驟 1: 檢查環境
# ====================
echo -e "${BLUE}📋 步驟 1/5: 檢查系統環境...${NC}"

# 檢查是否為 Linux
if [[ "$OSTYPE" != "linux-gnu"* ]]; then
    echo -e "${RED}❌ 此腳本目前僅支援 Linux 系統${NC}"
    exit 1
fi

# 檢查必要指令
MISSING_TOOLS=()
for tool in git curl python3; do
    if ! command -v $tool &> /dev/null; then
        MISSING_TOOLS+=($tool)
    fi
done

if [ ${#MISSING_TOOLS[@]} -gt 0 ]; then
    echo -e "${YELLOW}⚠️  缺少必要工具: ${MISSING_TOOLS[*]}${NC}"
    echo "正在嘗試安裝..."
    sudo apt-get update
    sudo apt-get install -y ${MISSING_TOOLS[*]}
fi

echo -e "${GREEN}✅ 環境檢查通過${NC}"
echo ""

# ====================
# 步驟 2: 檢查 OpenClaw
# ====================
echo -e "${BLUE}📋 步驟 2/5: 檢查 OpenClaw 安裝...${NC}"

if ! command -v openclaw &> /dev/null; then
    echo -e "${YELLOW}⚠️  未檢測到 OpenClaw${NC}"
    echo "請先安裝 OpenClaw:"
    echo "  npm install -g openclaw"
    echo ""
    echo "或參考官方文件: https://docs.openclaw.ai"
    exit 1
fi

OPENCLAW_VERSION=$(openclaw --version 2>/dev/null || echo "unknown")
echo -e "${GREEN}✅ OpenClaw 已安裝 (版本: $OPENCLAW_VERSION)${NC}"
echo ""

# ====================
# 步驟 3: 建立工作目錄結構
# ====================
echo -e "${BLUE}📋 步驟 3/5: 建立工作目錄...${NC}"

# 建立目錄
mkdir -p "$MEMORY_DIR"
mkdir -p "$AGENTS_DIR"
mkdir -p "$WORKSPACE_DIR/.openclaw"

echo -e "${GREEN}✅ 目錄結構已建立${NC}"
echo "   • $WORKSPACE_DIR"
echo "   • $MEMORY_DIR"
echo "   • $AGENTS_DIR"
echo ""

# ====================
# 步驟 4: 安裝工具包
# ====================
echo -e "${BLUE}📋 步驟 4/5: 安裝赤川經理工具包...${NC}"

# 下載工具包（這裡使用本地複製，實際使用時可以改成 git clone）
echo "設定檔案..."

# 如果這個腳本是被 curl 執行的，需要從 GitHub 下載檔案
# 否則使用本地檔案
SCRIPT_SOURCE="${BASH_SOURCE[0]}"
if [[ "$SCRIPT_SOURCE" == "/dev/stdin" ]] || [[ "$0" == "bash" ]]; then
    # 被 pipe 執行，需要下載檔案
    echo "從遠端下載設定檔..."
    
    # 下載對話接續系統
    curl -fsSL "https://raw.githubusercontent.com/你的帳號/openclaw-setup/main/conversation_continuity.py" \
        -o "$WORKSPACE_DIR/conversation_continuity.py" 2>/dev/null || \
        echo -e "${YELLOW}⚠️  無法下載 conversation_continuity.py${NC}"
    
    # 下載代理夥伴手冊
    curl -fsSL "https://raw.githubusercontent.com/你的帳號/openclaw-setup/main/agents/AGENT-OPS.md" \
        -o "$AGENTS_DIR/AGENT-OPS.md" 2>/dev/null || \
        echo -e "${YELLOW}⚠️  無法下載 AGENT-OPS.md${NC}"
    
    curl -fsSL "https://raw.githubusercontent.com/你的帳號/openclaw-setup/main/agents/AGENT-CODE.md" \
        -o "$AGENTS_DIR/AGENT-CODE.md" 2>/dev/null || \
        echo -e "${YELLOW}⚠️  無法下載 AGENT-CODE.md${NC}"
    
    curl -fsSL "https://raw.githubusercontent.com/你的帳號/openclaw-setup/main/agents/AGENT-SEARCH.md" \
        -o "$AGENTS_DIR/AGENT-SEARCH.md" 2>/dev/null || \
        echo -e "${YELLOW}⚠️  無法下載 AGENT-SEARCH.md${NC}"
else
    # 本地執行，複製檔案
    SCRIPT_DIR="$(cd "$(dirname "$SCRIPT_SOURCE")" && pwd)"
    
    # 複製對話接續系統
    if [ -f "$SCRIPT_DIR/conversation_continuity.py" ]; then
        cp "$SCRIPT_DIR/conversation_continuity.py" "$WORKSPACE_DIR/"
        echo "   • conversation_continuity.py"
    fi
    
    # 複製代理夥伴手冊
    if [ -d "$SCRIPT_DIR/agents" ]; then
        cp -r "$SCRIPT_DIR/agents/"* "$AGENTS_DIR/"
        echo "   • Agent 手冊 (${GREEN}$(ls "$SCRIPT_DIR/agents/" | wc -l)${NC} 個)"
    fi
fi

# 設定執行權限
chmod +x "$WORKSPACE_DIR/conversation_continuity.py" 2>/dev/null || true

echo -e "${GREEN}✅ 工具包安裝完成${NC}"
echo ""

# ====================
# 步驟 5: 設定 Shell Alias
# ====================
echo -e "${BLUE}📋 步驟 5/5: 設定 Shell 快捷指令...${NC}"

# 檢查 shell 類型
if [ -f "$HOME/.zshrc" ]; then
    SHELL_RC="$HOME/.zshrc"
    SHELL_TYPE="zsh"
elif [ -f "$HOME/.bashrc" ]; then
    SHELL_RC="$HOME/.bashrc"
    SHELL_TYPE="bash"
else
    SHELL_RC="$HOME/.bashrc"
    SHELL_TYPE="bash"
fi

# 檢查是否已經設定過
if grep -q "# 🦊 赤川經理的 OpenClaw 設定" "$SHELL_RC" 2>/dev/null; then
    echo -e "${YELLOW}⚠️  已經設定過快捷指令，跳過此步驟${NC}"
else
    # 加入 alias
    cat >> "$SHELL_RC" << 'EOF'

# 🦊 赤川經理的 OpenClaw 設定
# ============================

# 快速啟動
alias localai='openclaw launch --model llama3.2'
alias cloudai='openclaw launch --model kimi-k2.5:cloud'
alias smartai='openclaw launch --model phi4'

# 帳號管理
alias resetai='sudo systemctl stop ollama && pkill -9 ollama 2>/dev/null || true && openclaw gateway stop 2>/dev/null || true && rm -rf ~/.ollama/id_ed25519* && sudo rm -rf /usr/share/ollama/.ollama/id_ed25519* && rm -rf ~/.openclaw/agents/main/sessions/* && sudo systemctl start ollama && sleep 2 && openclaw launch --model kimi-k2.5:cloud'

# 狀態檢查
alias aistatus='openclaw status'
alias aihealth='openclaw gateway status'

# 對話接續
alias savechat='cd ~/.openclaw/workspace && python3 -c "from conversation_continuity import resume_text; print(\"\\n=== 複製以下內容到新對話 ===\\n\"); print(resume_text())"'
alias workdir='cd ~/.openclaw/workspace'

# 切換到工作目錄
cd ~/.openclaw/workspace

EOF

    echo -e "${GREEN}✅ 快捷指令已加入 $SHELL_RC${NC}"
fi

echo ""
echo "========================================"
echo -e "${GREEN}🎉 安裝完成！${NC}"
echo "========================================"
echo ""
echo "可用指令："
echo "  localai   - 啟動本地 llama3.2（零流量）"
echo "  cloudai   - 啟動雲端 kimi-k2.5（效果好）"
echo "  smartai   - 啟動本地 phi4（較慢但聰明）"
echo "  resetai   - 重置並換帳號"
echo "  savechat  - 顯示對話接續文字"
echo "  workdir   - 切換到工作目錄"
echo "  aistatus  - 查看 AI 狀態"
echo ""
echo -e "${YELLOW}⚠️  請執行以下指令重新載入設定：${NC}"
echo "  source $SHELL_RC"
echo ""
echo -e "${BLUE}💡 使用建議：${NC}"
echo "  • 簡單任務 → localai"
echo "  • 複雜任務 → cloudai"
echo "  • 流量不足 → smartai 或 localai"
echo ""
echo "🦊 赤川經理 - 準備就緒！"
