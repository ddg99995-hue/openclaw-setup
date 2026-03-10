#!/usr/bin/env python3
"""
對話接續系統 - Conversation Continuity System

解決問題：換帳號後對話記憶消失，無法接續上下文

使用方法：
1. 切換帳號前：執行 save_context() 儲存當前對話摘要
2. 切換帳號後：執行 load_context() 讀取前一段對話

檔案儲存位置：~/.openclaw/workspace/memory/context_queue.json
"""

import json
import os
from datetime import datetime
from typing import Optional, List, Dict, Any

# 設定檔路徑
CONTEXT_FILE = os.path.expanduser("~/.openclaw/workspace/memory/context_queue.json")
MAX_CONTEXTS = 10  # 保留最近 N 段對話

class ConversationContinuity:
    """對話接續管理器"""
    
    def __init__(self):
        self.contexts: List[Dict[str, Any]] = []
        self._ensure_memory_dir()
        self._load()
    
    def _ensure_memory_dir(self):
        """確保 memory 目錄存在"""
        os.makedirs(os.path.dirname(CONTEXT_FILE), exist_ok=True)
    
    def _load(self):
        """從檔案載入對話歷史"""
        if os.path.exists(CONTEXT_FILE):
            try:
                with open(CONTEXT_FILE, 'r', encoding='utf-8') as f:
                    data = json.load(f)
                    self.contexts = data.get('contexts', [])
            except Exception as e:
                print(f"載入失敗: {e}")
                self.contexts = []
    
    def _save(self):
        """儲存對話歷史到檔案"""
        try:
            with open(CONTEXT_FILE, 'w', encoding='utf-8') as f:
                json.dump({
                    'contexts': self.contexts,
                    'last_updated': datetime.now().isoformat()
                }, f, ensure_ascii=False, indent=2)
        except Exception as e:
            print(f"儲存失敗: {e}")
    
    def save_context(self, summary: str, key_points: List[str], 
                     next_steps: Optional[List[str]] = None,
                     metadata: Optional[Dict] = None) -> str:
        """
        儲存當前對話上下文
        
        Args:
            summary: 對話摘要（1-2句話）
            key_points: 關鍵資訊列表
            next_steps: 待辦事項（可選）
            metadata: 額外資訊（可選）
        
        Returns:
            context_id: 這段上下文的 ID，換帳號後用這個 ID 載入
        """
        context_id = f"ctx_{datetime.now().strftime('%Y%m%d_%H%M%S')}"
        
        context = {
            'id': context_id,
            'timestamp': datetime.now().isoformat(),
            'summary': summary,
            'key_points': key_points,
            'next_steps': next_steps or [],
            'metadata': metadata or {}
        }
        
        # 加入佇列，保持最新 N 筆
        self.contexts.insert(0, context)
        self.contexts = self.contexts[:MAX_CONTEXTS]
        
        self._save()
        return context_id
    
    def load_context(self, context_id: Optional[str] = None) -> Optional[Dict[str, Any]]:
        """
        載入對話上下文
        
        Args:
            context_id: 要載入的上下文 ID，None 則載入最新的一筆
        
        Returns:
            上下文資料，如果找不到則返回 None
        """
        if not self.contexts:
            return None
        
        if context_id:
            for ctx in self.contexts:
                if ctx['id'] == context_id:
                    return ctx
            return None
        
        return self.contexts[0]  # 返回最新的
    
    def list_contexts(self) -> List[Dict[str, str]]:
        """列出所有可用的上下文摘要"""
        return [
            {
                'id': ctx['id'],
                'summary': ctx['summary'][:50] + '...' if len(ctx['summary']) > 50 else ctx['summary'],
                'time': ctx['timestamp']
            }
            for ctx in self.contexts
        ]
    
    def format_for_agent(self, context: Dict[str, Any]) -> str:
        """
        將上下文格式化為給 AI 讀取的格式
        
        換帳號後，把這段文字貼給新的對話，我就能接續上下文
        """
        lines = [
            "=" * 50,
            "📋 前一段對話摘要",
            "=" * 50,
            f"",
            f"📝 摘要：{context['summary']}",
            f"",
            f"🔑 關鍵資訊："
        ]
        
        for point in context['key_points']:
            lines.append(f"   • {point}")
        
        if context.get('next_steps'):
            lines.extend([
                f"",
                f"⏳ 待辦事項："
            ])
            for step in context['next_steps']:
                lines.append(f"   • {step}")
        
        lines.extend([
            "",
            "=" * 50,
            f"Context ID: {context['id']}",
            "=" * 50
        ])
        
        return "\n".join(lines)


# === 快速使用函式 ===

_continuity = ConversationContinuity()

def save(summary: str, key_points: List[str], 
         next_steps: Optional[List[str]] = None) -> str:
    """快速儲存上下文"""
    return _continuity.save_context(summary, key_points, next_steps)

def load(context_id: Optional[str] = None) -> Optional[Dict]:
    """快速載入上下文"""
    return _continuity.load_context(context_id)

def list_all() -> List[Dict]:
    """列出所有上下文"""
    return _continuity.list_contexts()

def resume_text(context_id: Optional[str] = None) -> str:
    """
    生成接續對話用的文字
    
    換帳號後，把這個函式回傳的文字貼到新對話的第一句，
    我就能知道前一段對話的內容
    """
    ctx = _continuity.load_context(context_id)
    if not ctx:
        return "找不到上下文記錄"
    return _continuity.format_for_agent(ctx)


# === 使用範例 ===

if __name__ == "__main__":
    print("🦊 赤川經理的對話接續系統")
    print("=" * 50)
    print()
    print("使用方式：")
    print()
    print("1️⃣  切換帳號前，在 Python 執行：")
    print("   from conversation_continuity import save")
    print("   save(")
    print("       summary='正在開發天氣查詢功能',")
    print("       key_points=['使用 Open-Meteo API', '需要處理中文城市名'],")
    print("       next_steps=['測試 API 回應格式']")
    print("   )")
    print()
    print("2️⃣  切換帳號後，把這段文字貼給我：")
    print("   【接續對話】")
    print("   然後貼上 resume_text() 的輸出")
    print()
    print("目前儲存的上下文：")
    for ctx in list_all():
        print(f"   • {ctx['id']}: {ctx['summary']}")
