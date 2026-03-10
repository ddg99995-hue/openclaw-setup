#!/bin/bash
set -e

echo "========================================"
echo "OpenClaw 暴力重置腳本"
echo "警告：這會清除所有身份憑證和對話紀錄"
echo "========================================"
echo ""

# 確認提示
read -p "確定要繼續嗎？這會清除：
  • Ollama 身份憑證
  • OpenClaw 對話紀錄
  • 重新啟動服務

輸入 (reset) 確認執行: " confirm

if [[ "$confirm" != "reset" ]]; then
    echo ""
    echo "❌ 已取消重置"
    exit 1
fi

echo ""
echo "🔄 步驟 1/6：停止 Ollama 服務..."
sudo systemctl stop ollama 2>/dev/null || true
pkill -9 ollama 2>/dev/null || true

echo "🔄 步驟 2/6：停止 OpenClaw Gateway..."
openclaw gateway stop 2>/dev/null || true

echo "🔄 步驟 3/6：清除使用者層級身份憑證..."
rm -rf ~/.ollama/id_ed25519*

echo "🔄 步驟 4/6：清除系統層級身份憑證..."
sudo rm -rf /usr/share/ollama/.ollama/id_ed25519*

echo "🔄 步驟 5/6：清除對話紀錄..."
rm -rf ~/.openclaw/agents/main/sessions/*

echo "🔄 步驟 6/6：重新啟動服務..."
sudo systemctl start ollama
sleep 2

echo ""
echo "========================================"
echo "✅ 重置完成！"
echo "========================================"
echo ""
echo "正在啟動 OpenClaw..."
echo "（請稍候，將顯示授權網址）"
echo ""

# 啟動 OpenClaw
openclaw launch --model kimi-k2.5:cloud
