<!-- Powered by BDD Extension for BMad -->

# BMad 與 BDD 流程整合任務

## 任務目標

提供 BMad Orchestrator 與 BDD 擴展之間的無縫整合，處理開發方式選擇和代理人切換。

## 觸發情境

**由 BMad Orchestrator 調用**，當使用者表達想要使用 BDD 開發方式時。

## 整合流程

### 階段 1: 環境驗證

#### 1.1 檢查 BMad 環境
```bash
# 驗證 BMad 核心組件
echo "🔍 檢查 BMad 環境..."

# 檢查必要的 BMad 代理人
required_agents=("bmad-orchestrator" "dev" "pm" "architect")
for agent in "${required_agents[@]}"; do
    if [ -f "bmad-core/agents/$agent.md" ]; then
        echo "✅ $agent 代理人存在"
    else
        echo "❌ 缺少 $agent 代理人"
    fi
done
```

#### 1.2 檢查 BMad 規劃文件
```bash
# 驗證規劃階段完成度
echo "📋 檢查規劃文件..."

if [ -f "docs/prd.md" ]; then
    echo "✅ PRD 文件存在"
    prd_ready=true
else
    echo "⚠️  PRD 文件不存在"
    prd_ready=false
fi

if [ -f "docs/architecture.md" ]; then
    echo "✅ 架構文件存在"  
    arch_ready=true
else
    echo "⚠️  架構文件不存在"
    arch_ready=false
fi
```

### 階段 2: 準備狀態評估

#### 2.1 評估 BDD 開發準備度
基於檢查結果，評估是否可以開始 BDD 開發：

**完全準備就緒** (PRD + 架構都存在):
```
✅ BMad 規劃階段完成
✅ 可以直接開始 BDD 開發

建議流程：
1. 立即切換到 BDD-SM 代理人
2. 開始建立 BDD Story
```

**部分準備** (缺少部分文件):
```
⚠️  規劃階段未完全完成

建議先完成：
- [ ] 缺少 PRD：請先執行 *agent pm 建立產品需求
- [ ] 缺少架構：請先執行 *agent architect 設計系統架構

完成後再回到 BDD 流程。
```

**未準備** (缺少關鍵文件):
```
❌ 規劃階段未完成，無法開始 BDD 開發

必須先完成標準 BMad 規劃流程：
1. *agent pm - 建立 PRD
2. *agent architect - 設計架構  
3. 再回到選擇 BDD 開發方式
```

### 階段 3: 功能複雜度分析

#### 3.1 智能開發方式建議
如果準備就緒，分析功能特性並提供建議：

**分析維度**:
- **業務複雜度**: 基於 PRD 內容分析
- **技術複雜度**: 基於架構文件分析  
- **使用者互動**: 基於功能描述分析
- **測試需求**: 基於品質要求分析

**決策矩陣**:
```
BDD 開發建議情況：
✅ 複雜的業務規則和邏輯
✅ 多個使用者角色互動
✅ 重要的核心功能  
✅ 需要詳細驗收測試
✅ 後續維護和擴展頻繁

標準開發建議情況：
✅ 簡單 CRUD 操作
✅ 內部管理功能
✅ 時程較為緊迫
✅ 技術實作為主
```

#### 3.2 提供個性化建議
```
🔍 功能分析結果：

基於您的 PRD 和架構分析：
• 業務複雜度: [高/中/低]
• 使用者互動: [複雜/中等/簡單]  
• 核心重要性: [關鍵/重要/一般]
• 測試需求: [嚴格/標準/基本]

💡 建議: [BDD 開發/標準開發]

理由：
- [具體原因 1]
- [具體原因 2] 
- [具體原因 3]

您的選擇：
1. 接受建議 - [推薦的開發方式]
2. 使用 BDD 開發 (場景驅動、測試先行)  
3. 使用標準開發 (直接實作)
4. 查看詳細比較
```

### 階段 4: 代理人切換處理

#### 4.1 BDD 開發路徑
如果使用者選擇 BDD 開發：

```
✅ 啟動 BDD 開發流程

正在準備 BDD 環境：
• 載入 BDD Story 模板
• 準備 BDD 測試框架
• 整合您的架構設計

🔄 切換到 BDD Scrum Master...

請在新的對話中輸入：*agent bdd-sm
然後執行：*create-bdd-story
```

#### 4.2 標準開發路徑  
如果使用者選擇標準開發：

```
✅ 使用標準開發流程

🔄 切換到標準開發者...

請在新的對話中輸入：*agent dev
然後基於 PRD 和架構開始實作。
```

### 階段 5: 後續指引

#### 5.1 BDD 開發後續步驟
```
📋 BDD 開發完整流程：

1. **Story 建立階段**:
   - *agent bdd-sm → *create-bdd-story
   - 建立包含完整 BDD 場景的 Story

2. **開發實作階段**:  
   - *agent dev → 實作 BDD Story
   - 基於 BDD 場景進行 TDD 開發

3. **品質確保階段**:
   - *agent qa → 檢查 BDD 測試通過
   - 驗證所有場景符合預期

記住：每個階段都建議使用新的對話，保持上下文清潔。
```

#### 5.2 混合開發策略
```
💡 專業提示：

您也可以針對不同功能採用不同開發方式：

• **核心業務功能** → 使用 BDD 開發
• **簡單輔助功能** → 使用標準開發
• **基礎設施功能** → 使用標準開發

這樣可以在保證品質的同時提高開發效率。
```

## 錯誤處理和故障排除

### 常見問題處理

#### 問題 1: BMad 版本不相容
```
❌ 偵測到 BMad 版本相容性問題

解決方案：
1. 檢查 .bmad-extension.yaml 中的相容性設定
2. 更新 BDD 擴展到相容版本
3. 或回退 BMad 到支援版本
```

#### 問題 2: 文件結構不正確
```
❌ 專案結構與預期不符

解決方案：  
1. 確保 docs/ 資料夾存在
2. 確保 BMad 核心檔案正確安裝
3. 重新初始化專案結構
```

#### 問題 3: 代理人載入失敗
```
❌ 無法載入 BDD-SM 代理人

解決方案：
1. 檢查 bdd-extensions/agents/bdd-sm.md 是否存在
2. 檢查檔案權限
3. 重新安裝 BDD 擴展
```

## 診斷和調試

### 整合狀態檢查
```bash
# 執行完整的整合診斷
echo "🔧 BDD 整合診斷..."

# 檢查 BMad 環境
bmad_version=$(cat bmad-core/version.yaml 2>/dev/null || echo "unknown")
echo "BMad 版本: $bmad_version"

# 檢查 BDD 擴展
bdd_version=$(cat bdd-extensions/.bmad-extension.yaml | grep version | cut -d'"' -f4)
echo "BDD 擴展版本: $bdd_version"

# 檢查相容性
echo "相容性狀態: [檢查結果]"

# 生成診斷報告
echo "📊 診斷報告已生成: logs/bdd-integration-diagnostic.log"
```

這個整合任務確保了 BMad 和 BDD 擴展之間的無縫協作！