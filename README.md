# BMad BDD Extension

將完整的 BDD (Behavior-Driven Development) 工作流程整合到 BMad 開發環境中，提供場景驅動的開發體驗。

![Version](https://img.shields.io/badge/version-1.1.0-blue)
![BMad Compatibility](https://img.shields.io/badge/BMad-4.x%20%7C%205.x%20%7C%206.x-green)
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

### 📋 **Decision Table 智能整合**
- 智能判斷複雜邏輯是否需要 Decision Table
- BDD 場景 ↔ Decision Table 雙向同步
- 完整邏輯覆蓋率分析和測試策略
- 確保業務規則完整性和一致性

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

- BMad v4.x 或更高版本 (推薦 v6.x 最新版本)
- Node.js (用於腳本執行)
- Git (用於版本控制)

### 安裝步驟

#### 自動安裝 (推薦)

1. **克隆擴展套件**
   ```bash
   git clone <repository-url> bmad-bdd-extension
   cd bmad-bdd-extension/src
   ```

2. **執行安裝腳本**

   **Windows (PowerShell):**
   ```powershell
   .\scripts\install-to-project.ps1 -TargetProject "C:\path\to\your\bmad-project"
   ```

   **Linux/macOS (Bash):**
   ```bash
   ./scripts/install-to-project.sh /path/to/your/bmad-project
   ```

3. **完成安裝**
   - 安裝腳本會自動檢測您的 BMad 版本
   - 自動配置所有必要的文件和資料夾
   - 如果檢測到 Claude Code，會自動安裝斜線命令支援
   - 自動安裝 GitHub Copilot chatmode 支援

#### 手動安裝

如果您偏好手動安裝或需要自定義配置：

1. **克隆擴展套件**
   ```bash
   git clone <repository-url> bmad-bdd-extension
   cd bmad-bdd-extension/src
   ```

2. **複製核心文件**
   ```bash
   # 複製代理人文件
   cp agents/bdd-sm.md path/to/your/project/.bmad-core/agents/

   # 複製任務文件
   cp tasks/*.md path/to/your/project/.bmad-core/tasks/

   # 複製工作流程文件
   cp workflows/bdd-development.md path/to/your/project/.bmad-core/workflows/

   # 複製模板文件
   cp templates/*.md path/to/your/project/.bmad-core/templates/

   # 複製適配器文件
   cp adapters/bmad-adapter.md path/to/your/project/.bmad-core/adapters/

   # 複製配置文件
   cp .bmad-extension.yaml path/to/your/project/
   cp config.yaml path/to/your/project/
   ```

3. **選擇性安裝額外支援**
   ```bash
   # 安裝 Claude Code 斜線命令支援（如果使用 Claude Code）
   cp claude-commands/bdd-sm.md path/to/your/project/.claude/commands/BMad/agents/

   # 安裝 GitHub Copilot chatmode 支援
   cp chatmodes/bdd-sm.chatmode.md path/to/your/project/.github/chatmodes/
   ```

4. **驗證安裝**
   ```bash
   # 測試 BDD 擴展載入
   ./scripts/test-installation.sh
   ```

#### 安裝後使用方式

安裝完成後，您有多種方式使用 BDD 擴展：

1. **BMad 標準命令**
   ```bash
   *agent bdd-sm
   *help  # 查看可用命令
   ```

2. **Claude Code 斜線命令** (如果已安裝 Claude Code)
   ```
   /BMad\agents:bdd-sm
   ```

3. **GitHub Copilot chatmode** (在支援的編輯器中)
   - 選擇 "BDD Scrum Master" chatmode
   - 直接開始 BDD 開發流程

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

#### 3. 建立 BDD Story + Decision Table
```bash
# 切換到 BDD Scrum Master
*agent bdd-sm

# 建立包含完整 BDD 場景的 Story (智能判斷是否需要 Decision Table)
*create-bdd-story --feature="用戶註冊"

# 如果需要分析邏輯覆蓋率
*analyze-coverage

# 如果需要從 Decision Table 同步場景
*sync-bdd-from-dt
```

#### 4. 實作功能
```bash
# 切換到標準開發者（使用新對話）
*agent dev

# 基於 BDD Story 進行 TDD 開發
"請實作 docs/stories/user-registration.md 中的功能"
```

## 📋 完整工作流程

### BDD + Decision Table 整合流程
```mermaid
graph TD
    A[BMad 規劃] --> B[開發方式選擇]
    B --> C[BDD Story 建立]
    C --> D[智能分析複雜度]
    D --> E{需要 Decision Table?}
    E -->|是| F[建立 Decision Table]
    E -->|否| H[BDD 測試先行]
    F --> G[BDD ↔ DT 一致性檢查]
    G --> H[BDD 測試先行]
    H --> I[TDD 開發實作]
    I --> J[邏輯覆蓋率驗證]
    J --> K[功能交付]
    
    A1[PM: PRD] --> A
    A2[Architect: 架構] --> A
    C1[BDD-SM: 場景設計] --> C
    F1[BDD-SM: DT 建立] --> F
    G1[BDD-SM: 一致性驗證] --> G
    H1[Dev: 建立測試] --> H
    I1[Dev: 實作功能] --> I
    J1[QA: 覆蓋率測試] --> J
```

### 與標準開發的比較

| 階段 | BDD + Decision Table 開發 | 標準開發 |
|------|----------|----------|
| **需求分析** | BMad PM + Architect | BMad PM + Architect |
| **設計方式** | BDD 場景 + Decision Table 雙重驅動 | 架構文件驅動設計 |
| **邏輯完整性** | Decision Table 確保 100% 邏輯覆蓋 | 依賴開發者經驗判斷 |
| **開發流程** | 測試先行 TDD + 邏輯矩陣驗證 | 直接實作 |
| **API 設計** | 基於場景 + DT 規則 Just-in-Time | 基於架構預先設計 |
| **測試策略** | BDD 測試 + DT 規則測試 + 單元測試 | 單元測試 + 整合測試 |
| **適用場景** | 複雜業務邏輯、多條件判斷、核心功能 | 簡單功能、快速實作 |

## 🔧 進階配置

### 自定義模板

#### BDD Story 模板
1. 編輯 `templates/bdd-story-template.md`
2. 調整場景格式或新增自定義欄位
3. 重新載入 BDD-SM 代理人

#### Decision Table 模板
1. 編輯 `templates/decision-table-template.md`
2. 自定義條件和動作的格式
3. 調整邏輯分析的結構

### BMad 版本適配

```yaml
# .bmad-extension.yaml
compatibility:
  bmad_versions: ["4.x", "5.x", "6.x"]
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
├── src/                        # 擴展源碼
│   ├── agents/                 # BDD 專用代理人
│   │   └── bdd-sm.md          # BDD Scrum Master
│   ├── tasks/                  # BDD 相關任務
│   │   ├── create-bdd-story.md # 建立 BDD Story
│   │   ├── bdd-integration.md  # BMad 整合任務
│   │   ├── sync-bdd-from-dt.md # 從 Decision Table 同步 BDD 場景
│   │   ├── analyze-coverage.md # 分析邏輯覆蓋率
│   │   └── validate-next-story.md # 驗證 Story 完整性
│   ├── workflows/              # BDD 工作流程定義
│   │   └── bdd-development.md  # 完整 BDD 開發流程
│   ├── templates/              # Story 和測試模板
│   │   ├── bdd-story-template.md # BDD Story 模板
│   │   └── decision-table-template.md # Decision Table 模板
│   ├── adapters/               # 版本適配器
│   │   └── bmad-adapter.md     # BMad 版本適配
│   ├── claude-commands/        # Claude Code 斜線命令
│   │   └── bdd-sm.md          # BDD 斜線命令
│   ├── chatmodes/              # GitHub Copilot chatmode
│   │   └── bdd-sm.chatmode.md  # BDD chatmode 定義
│   ├── scripts/                # 自動化安裝腳本
│   │   ├── install-to-project.ps1  # Windows 安裝腳本
│   │   └── install-to-project.sh   # Linux/macOS 安裝腳本
│   ├── .bmad-extension.yaml    # 擴展配置
│   └── config.yaml            # BMad 擴展配置
├── docs/                       # 文件和指南
├── tests/                      # 擴展測試
└── README.md                   # 使用說明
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
- ✅ BMad v4.x-v6.x 相容性
- ✅ BDD Story 建立流程
- ✅ Decision Table 智能分析
- ✅ BDD ↔ DT 一致性檢查
- ✅ 邏輯覆蓋率分析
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

### v1.1.0 (2025-08-23)
- 📋 **Decision Table 智能整合** - 新增完整的 Decision Table 支援
  - 智能判斷複雜邏輯是否需要 Decision Table
  - BDD 場景 ↔ Decision Table 雙向同步功能
  - 完整邏輯覆蓋率分析和測試策略
  - Decision Table 模板和一致性驗證
  - 新增任務: `sync-bdd-from-dt`, `analyze-coverage`, `validate-next-story`
- 🔧 安裝腳本修正和優化
- 📚 文件更新，重點說明 Decision Table 整合流程

### v1.0.0 (2025-08-23)
- ✨ 初始發布
- 🧪 完整 BDD 工作流程支援
- 🔄 BMad v4.x/5.x/6.x 完全相容
- 🛡️ 自動版本適配機制
- 🪟 Windows PowerShell 自動安裝腳本
- 🐧 Linux/macOS Bash 自動安裝腳本
- ⚡ Claude Code 斜線命令支援
- 💬 GitHub Copilot chatmode 整合
- 📋 完整文件和範例
- 🆕 支援最新 BMad v6.x 架構

---

**開始使用 BDD 擴展，體驗場景驅動的開發樂趣！** 🚀