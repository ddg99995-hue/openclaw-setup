# 🛠️ Agent-Ops 使用手冊

**角色**：系統管理專員  
**負責範圍**：系統設定、sudo 權限、環境配置

---

## 系統資訊

### 檢查指令
```bash
# 用戶和權限
whoami && id

# Ubuntu 版本
lsb_release -a

# Python 環境
which python3 && python3 --version

# 磁碟和記憶體
df -h / && free -h

# sudo 權限
sudo -l
```

### 設定 sudo 免密
```bash
# 方法 1：編輯 /etc/sudoers（需要 root）
sudo visudo
# 加入這行：
# rudolf ALL=(ALL) NOPASSWD: ALL

# 方法 2：建立獨立檔案（推薦）
echo "rudolf ALL=(ALL) NOPASSWD: ALL" | sudo tee /etc/sudoers.d/rudolf-nopasswd
sudo chmod 440 /etc/sudoers.d/rudolf-nopasswd
```

---

## 環境配置清單

- [ ] 檢查系統版本
- [ ] 檢查 Python/Node 環境
- [ ] 設定 sudo 免密
- [ ] 安裝常用工具 (git, curl, wget, etc.)
- [ ] 設定 SSH key（如果需要）

---

## 注意事項

⚠️ **sudo 免密的安全風險**：
- 任何人取得你的帳號就能執行任何系統指令
- 建議只在個人開發機使用，不要在生產環境或伺服器使用

---

**建立時間**：2026-03-09  
**最後更新**：2026-03-09