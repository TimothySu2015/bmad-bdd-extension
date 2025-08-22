# BMad BDD Extension

將完整的 BDD (Behavior-Driven Development) 工作流程整合到 BMad 開發環境中，提供場景驅動的開發體驗。

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![BMad Compatibility](https://img.shields.io/badge/BMad-4.x%20%7C%205.x-green)
![License](https://img.shields.io/badge/license-MIT-green)

## 🎯 功能特色

### ✨ **無縫整合**
- 與 BMad 標準流程完全相容
- 不修改任何原有 BMad 代理人
- 保持 BMad 的完整功能

### 🧪 **完整 BDD 工作流程**
- BDD 場景先行設計
- 從場景推導技術需求
- Just-in-Time API 設計
- 測試驅動開發 (TDD)

### 🔄 **靈活選擇**
- 支援 BDD 開發和標準開發混用
- 智能推薦開發方式
- 使用者保有最終決策權

### 🛡️ **升級安全**
- 支援多個 BMad 版本
- 自動適配版本差異
- 獨立更新維護

## 🚀 快速開始

### 安裝需求

- BMad v4.x 或更高版本
- Node.js (用於腳本執行)
- Git (用於版本控制)

### 安裝步驟

1. **克隆擴展套件**
   ```bash
   git clone <repository-url> bmad-bdd-extension
   cd bmad-bdd-extension
   ```

2. **整合到專案**
   ```bash
   # 在您的 BMad 專案中
   cp -r bmad-bdd-extension/agents/* bmad-core/agents/
   cp -r bmad-bdd-extension/tasks/* bmad-core/tasks/
   cp -r bmad-bdd-extension/workflows/* bmad-core/workflows/
   cp bmad-bdd-extension/.bmad-extension.yaml .
   ```

3. **驗證安裝**
   ```bash
   # 測試 BDD 擴展載入
   ./scripts/test-installation.sh
   ```

### 基本使用

#### 1. 標準 BMad 規劃階段
```bash
# 建立產品需求
*agent pm
*create-doc prd

# 設計系統架構  
*agent architect
*create-doc architecture
```

#### 2. 選擇 BDD 開發方式
```bash
# 回到 Orchestrator
*agent bmad-orchestrator

# 使用者表達 BDD 意圖
用戶: "我想要用 BDD 方式開發用戶註冊功能"

# 獲得智能建議和切換指引
```

#### 3. 建立 BDD Story
```bash
# 切換到 BDD Scrum Master
*agent bdd-sm

# 建立包含完整 BDD 場景的 Story
*create-bdd-story --feature="用戶註冊"
```

#### 4. 實作功能
```bash
# 切換到標準開發者（使用新對話）
*agent dev

# 基於 BDD Story 進行 TDD 開發
"請實作 docs/stories/user-registration.md 中的功能"
```

## 📋 完整工作流程

### BDD 開發流程
```mermaid
graph TD
    A[BMad 規劃] --> B[開發方式選擇]
    B --> C[BDD Story 建立]
    C --> D[BDD 測試先行]
    D --> E[TDD 開發實作]
    E --> F[品質確保]
    F --> G[功能交付]
    
    A1[PM: PRD] --> A
    A2[Architect: 架構] --> A
    C1[BDD-SM: 場景設計] --> C
    D1[Dev: 建立測試] --> D
    E1[Dev: 實作功能] --> E
    F1[QA: 測試驗證] --> F
```

### 與標準開發的比較

| 階段 | BDD 開發 | 標準開發 |
|------|----------|----------|
| **需求分析** | BMad PM + Architect | BMad PM + Architect |
| **設計方式** | BDD 場景驅動設計 | 架構文件驅動設計 |
| **開發流程** | 測試先行 TDD | 直接實作 |
| **API 設計** | 基於場景 Just-in-Time | 基於架構預先設計 |
| **測試策略** | BDD 測試 + 單元測試 | 單元測試 + 整合測試 |
| **適用場景** | 複雜業務邏輯、核心功能 | 簡單功能、快速實作 |

## 🔧 進階配置

### 自定義 BDD Story 模板

1. 編輯 `templates/bdd-story-template.md`
2. 調整場景格式或新增自定義欄位
3. 重新載入 BDD-SM 代理人

### BMad 版本適配

```yaml
# .bmad-extension.yaml
compatibility:
  bmad_versions: ["4.x", "5.x"]
  auto_adapt: true
  check_on_startup: true
```

### 客製化開發建議

```yaml
# 調整智能推薦邏輯
development_recommendation:
  complexity_threshold: "medium"
  user_interaction_weight: 0.8
  business_criticality_weight: 0.9
```

## 📁 檔案結構說明

```
bmad-bdd-extension/
├── agents/                     # BDD 專用代理人
│   └── bdd-sm.md              # BDD Scrum Master
├── tasks/                      # BDD 相關任務
│   ├── create-bdd-story.md    # 建立 BDD Story
│   └── bdd-integration.md     # BMad 整合任務
├── workflows/                  # BDD 工作流程定義
│   └── bdd-development.md     # 完整 BDD 開發流程
├── templates/                  # Story 和測試模板
│   ├── bdd-story-template.md  # BDD Story 模板
│   └── bdd-test-template.md   # BDD 測試模板
├── adapters/                   # 版本適配器
│   └── bmad-adapter.md        # BMad 版本適配
├── scripts/                    # 自動化腳本
├── docs/                       # 文件和指南
├── tests/                      # 擴展測試
└── .bmad-extension.yaml       # 擴展配置
```

## 🧪 測試和驗證

### 運行測試
```bash
# 完整測試套件
npm run test

# 相容性測試
npm run test:compatibility

# 整合測試
npm run test:integration
```

### 測試涵蓋範圍
- ✅ BMad v4.x 相容性
- ✅ BDD Story 建立流程
- ✅ 代理人切換機制
- ✅ 模板渲染功能
- ✅ 錯誤處理機制

## 🤝 貢獻指南

### 開發環境設置
```bash
# 克隆倉庫
git clone <repository-url>
cd bmad-bdd-extension

# 安裝開發依賴
npm install --dev

# 啟動開發模式
npm run dev
```

### 提交規範
- 使用 [Conventional Commits](https://conventionalcommits.org/) 格式
- 每個 commit 包含清晰的變更說明
- 包含相應的測試用例

### Pull Request 流程
1. Fork 專案
2. 創建功能分支 (`git checkout -b feature/amazing-feature`)
3. 提交變更 (`git commit -m 'feat: add amazing feature'`)
4. 推送到分支 (`git push origin feature/amazing-feature`)
5. 開啟 Pull Request

## 📚 文件資源

- [完整使用指南](docs/user-guide.md)
- [開發者指南](docs/developer-guide.md)
- [API 參考](docs/api-reference.md)
- [故障排除](docs/troubleshooting.md)
- [版本更新日誌](CHANGELOG.md)

## 🆘 支援和反饋

### 常見問題
請參考 [FAQ](docs/FAQ.md) 或 [故障排除指南](docs/troubleshooting.md)。

### 問題報告
- 使用 [GitHub Issues](../../issues) 報告 bug
- 提供詳細的重現步驟和環境資訊
- 包含相關的日誌檔案

### 功能請求
- 使用 [GitHub Discussions](../../discussions) 討論新功能
- 說明使用情境和預期效益
- 歡迎提供實作建議

## 📄 授權條款

本專案採用 [MIT License](LICENSE) 授權條款。

## 🙏 致謝

- [BMad Method](https://bmad-method.com) - 提供優秀的 AI 驅動開發框架
- 社群貢獻者 - 感謝所有貢獻代碼和反饋的開發者
- [ToDoListBDD 專案](https://github.com/your-username/todolist-bdd) - 提供 BDD 工作流程的實踐基礎

## 📈 版本更新

### v1.0.0 (2025-08-22)
- ✨ 初始發布
- 🧪 完整 BDD 工作流程支援
- 🔄 BMad v4.x 完全相容
- 🛡️ 版本適配機制
- 📋 完整文件和範例

---

**開始使用 BDD 擴展，體驗場景驅動的開發樂趣！** 🚀