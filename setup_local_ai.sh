#!/bin/bash
# 本地 AI 模型設定腳本
# 執行方式: bash setup_local_ai.sh

echo "🦊 赤川經理 - 本地 AI 模型安裝腳本"
echo "================================"
echo ""

# 1. 安裝 llama3.2 模型
echo "📥 正在下載 llama3.2 模型..."
ollama pull llama3.2

if [ $? -eq 0 ]; then
    echo "✅ llama3.2 安裝成功"
else
    echo "❌ llama3.2 安裝失敗，請檢查網路連線"
    exit 1
fi

# 2. 安裝 phi4 模型（備用，效果更好但較大）
echo ""
echo "📥 正在下載 phi4 模型（備用選項）..."
ollama pull phi4

if [ $? -eq 0 ]; then
    echo "✅ phi4 安裝成功"
else
    echo "⚠️  phi4 安裝失敗，但 llama3.2 已可用"
fi

# 3. 建立快速切換 alias
echo ""
echo "📝 設定快速切換指令..."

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

# 加入 alias
cat >> "$SHELL_RC" << 'EOF'

# 🦊 赤川經理的 AI 模型快速切換指令
alias localai='openclaw launch --model llama3.2'
alias cloudai='openclaw launch --model kimi-k2.5:cloud'
alias smartai='openclaw launch --model phi4'
alias resetai='sudo systemctl stop ollama && pkill -9 ollama 2>/dev/null || true && openclaw gateway stop 2>/dev/null || true && rm -rf ~/.ollama/id_ed25519* && sudo rm -rf /usr/share/ollama/.ollama/id_ed25519* && rm -rf ~/.openclaw/agents/main/sessions/* && sudo systemctl start ollama && sleep 2 && openclaw launch --model kimi-k2.5:cloud'

# 顯示目前使用的模型
alias aistatus='echo "目前模型: $(openclaw status | grep "default" | awk -F"·" "{print \$2}" | xargs)"'
EOF

echo "✅ 快速切換指令已加入 $SHELL_RC"
echo ""

# 4. 顯示結果
echo "🎉 安裝完成！"
echo ""
echo "可用的快速指令："
echo "  localai  - 啟動本地 llama3.2 模型（零流量消耗）"
echo "  cloudai  - 啟動雲端 kimi-k2.5 模型（效果好）"
echo "  smartai  - 啟動本地 phi4 模型（效果較好但較慢）"
echo "  resetai  - 重置並換帳號"
echo "  aistatus - 查看目前使用中的模型"
echo ""
echo "使用方法："
echo "1. 重新載入 shell 配置: source $SHELL_RC"
echo "2. 切換到本地模型: localai"
echo "3. 切換到雲端模型: cloudai"
echo ""
echo "💡 建議："
echo "• 簡單任務（整理資料、寫簡單腳本）→ 用 localai"
echo "• 複雜任務（深度分析、寫複雜程式）→ 用 cloudai"
echo "• 流量快用完時 → 切換到 localai 或 smartai"
echo ""
echo "🦊 赤川經理 - 設定完成"