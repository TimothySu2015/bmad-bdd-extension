# BMad BDD Extension 快速開始指南

歡迎使用 BMad BDD Extension！本指南將幫助您在 5 分鐘內開始使用 BDD 驅動的開發流程。

## 🎯 概覽

BMad BDD Extension 將完整的 BDD (Behavior-Driven Development) 工作流程整合到您的 BMad 開發環境中，讓您可以選擇性地使用場景驅動的開發方式。

## 🚀 5 分鐘快速開始

### 步驟 1: 安裝擴展 (1 分鐘)

```bash
# 1. 克隆或下載 BDD 擴展
git clone <repository-url> bmad-bdd-extension

# 2. 進入您的 BMad 專案
cd your-bmad-project

# 3. 安裝 BDD 擴展
../bmad-bdd-extension/scripts/install-to-project.sh .

# 4. 驗證安裝
./scripts/test-installation.sh
```

### 步驟 2: 完成 BMad 規劃階段 (2 分鐘)

```bash
# 如果還沒有 PRD 和架構文件，先建立它們

# 建立產品需求文件
*agent pm
*create-doc prd

# 建立系統架構文件  
*agent architect
*create-doc architecture
```

### 步驟 3: 選擇 BDD 開發 (30 秒)

```bash
# 回到 Orchestrator
*agent bmad-orchestrator

# 告訴 Orchestrator 您想用 BDD 開發
用戶: "我想要用 BDD 方式開發用戶註冊功能"

# Orchestrator 會自動分析並建議切換到 BDD-SM
```

### 步驟 4: 建立 BDD Story (1 分鐘)

```bash
# 切換到 BDD Scrum Master (使用新對話)
*agent bdd-sm

# 建立包含完整 BDD 場景的 Story
*create-bdd-story --feature="用戶註冊"

# BDD-SM 會引導您完成：
# - 需求分析確認
# - BDD 場景撰寫  
# - 技術需求推導
# - API 設計
# - Story 檔案生成
```

### 步驟 5: 開始 TDD 開發 (30 秒設置)

```bash
# 切換到開發者 (使用新對話)
*agent dev

# 基於 BDD Story 開始開發
"請實作 docs/stories/user-registration.md 中的功能"

# Dev 會按照 BDD + TDD 流程：
# 1. 建立 BDD 測試 (Red)
# 2. 實作功能讓測試通過 (Green)  
# 3. 重構優化 (Refactor)
```

## 🎉 完成！

恭喜！您現在已經：
- ✅ 安裝了 BDD 擴展
- ✅ 建立了第一個 BDD Story
- ✅ 開始了 BDD 驅動的開發流程

## 📋 完整工作流程圖

```mermaid
graph LR
    A[BMad 規劃] --> B[選擇 BDD 開發]
    B --> C[建立 BDD Story]
    C --> D[TDD 開發]
    D --> E[QA 驗證]
    E --> F[功能完成]
    
    A1[PM + Architect] --> A
    B1[Orchestrator] --> B  
    C1[BDD-SM] --> C
    D1[Dev] --> D
    E1[QA] --> E
```

## 🔧 常用指令速查

| 動作 | 指令 | 說明 |
|------|------|------|
| **安裝驗證** | `./scripts/test-installation.sh` | 檢查安裝是否成功 |
| **選擇 BDD** | 告訴 Orchestrator 要用 BDD | 觸發開發方式選擇 |
| **建立 Story** | `*agent bdd-sm` → `*create-bdd-story` | 建立包含 BDD 場景的完整 Story |
| **開始開發** | `*agent dev` → 提供 Story 檔案 | 基於 BDD Story 進行 TDD 開發 |
| **查看幫助** | `*help` | 查看代理人可用指令 |

## 🎯 範例場景

### 範例 1: 簡單功能 (使用標準開發)

```bash
# 對於簡單的 CRUD 功能，Orchestrator 會建議標準開發
用戶: "我要建立一個系統設定頁面"
Orchestrator: "建議使用標準開發流程，直接用 *agent dev 開始實作"
```

### 範例 2: 複雜功能 (使用 BDD 開發)

```bash
# 對於複雜的業務功能，Orchestrator 會建議 BDD 開發
用戶: "我要建立購物車結帳流程"
Orchestrator: "建議使用 BDD 開發流程，切換到 *agent bdd-sm 建立 Story"
```

### 範例 3: 混合使用策略

在同一個專案中，您可以：
- **核心業務功能** → 使用 BDD 開發 (品質優先)
- **輔助管理功能** → 使用標準開發 (效率優先)
- **基礎設施功能** → 使用標準開發 (技術導向)

## 🤔 常見問題

### Q: 我的專案沒有 PRD 和架構文件怎麼辦？

**A:** 必須先完成 BMad 規劃階段：
```bash
*agent pm → 建立 PRD
*agent architect → 設計架構
# 然後才能選擇 BDD 開發
```

### Q: 如何知道該選擇 BDD 還是標準開發？

**A:** Orchestrator 會根據功能特性自動分析並建議：
- **複雜業務邏輯** → 建議 BDD
- **簡單 CRUD 功能** → 建議標準開發
- 您也可以自行決定

### Q: BDD Story 建立失敗怎麼辦？

**A:** 檢查以下項目：
- [ ] BMad 規劃文件是否完整 (docs/prd.md, docs/architecture.md)
- [ ] BDD 擴展是否正確安裝 (執行測試腳本)
- [ ] 功能需求描述是否清晰

### Q: 可以修改 BDD Story 模板嗎？

**A:** 當然可以！編輯 `templates/bdd-story-template.md` 檔案，下次建立 Story 時就會使用新模板。

## 🔗 更多資源

- **[完整使用指南](user-guide.md)**: 詳細的功能說明和進階用法
- **[開發者指南](developer-guide.md)**: 自定義和擴展開發
- **[故障排除](troubleshooting.md)**: 常見問題和解決方案
- **[API 參考](api-reference.md)**: 完整的 API 文件

## 💬 獲得幫助

- 🐛 **報告問題**: [GitHub Issues](../../issues)
- 💡 **功能請求**: [GitHub Discussions](../../discussions)  
- 📖 **查看文件**: [項目 Wiki](../../wiki)
- ❓ **常見問題**: [FAQ](FAQ.md)

---

**開始您的 BDD 開發之旅吧！** 🚀

> 💡 **專業提示**: BDD 的真正價值在於將業務需求轉換為可執行的場景，確保開發的功能真正符合使用者需求。不要為了 BDD 而 BDD，要根據功能複雜度選擇最適合的開發方式！