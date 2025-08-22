# CLAUDE.md

此檔案為 Claude Code (claude.ai/code) 在此代碼庫中工作時提供指導。

## 專案概述

BMad BDD Extension 是一個將完整 BDD (Behavior-Driven Development) 工作流程整合到 BMad 開發環境中的擴展套件。此專案提供場景驅動的開發體驗，讓開發者可以選擇性地使用 BDD 方法論進行開發。

## 常用指令

### 測試指令
- `npm test` - 執行完整測試套件 (使用 Jest)
- `npm run test:watch` - 監視模式下執行測試
- `npm run test:coverage` - 執行測試並生成覆蓋率報告
- `npm run test:compatibility` - 執行 BMad 相容性測試 (bash scripts/test-compatibility.sh)
- `npm run test:integration` - 執行整合測試 (bash scripts/test-integration.sh)

### 程式碼品質指令
- `npm run lint` - 執行 ESLint 檢查 JavaScript 和 Markdown 檔案
- `npm run lint:fix` - 自動修復 ESLint 發現的問題

### 開發指令
- `npm run dev` - 開發模式 (使用 nodemon 監視變更並執行測試)
- `npm run build` - 建置擴展套件 (bash scripts/build-extension.sh)
- `npm run validate-config` - 驗證配置檔案 (node scripts/validate-config.js)
- `npm run check-bmad-compatibility` - 檢查 BMad 相容性 (node scripts/check-compatibility.js)

### 安裝與部署指令
- `npm run install-to-project` - 安裝擴展到專案 (bash scripts/install-to-project.sh)
- `npm run uninstall-from-project` - 從專案移除擴展 (bash scripts/uninstall-from-project.sh)

### 文件與發布指令
- `npm run generate-docs` - 產生文件 (bash scripts/generate-docs.sh)
- `npm run release` - 發布新版本 (standard-version)

## 程式碼架構

### 核心組件

**代理人系統 (Agents)**
- `src/agents/bdd-sm.md` - BDD Scrum Master 代理人，負責 BDD Story 建立和場景設計
- 整合 BMad 標準流程，提供專精的 BDD 場景撰寫和技術需求推導功能

**任務系統 (Tasks)**
- `src/tasks/create-bdd-story.md` - 建立 BDD Story 任務的完整工作流程
- `src/tasks/bdd-integration.md` - BMad 整合任務，處理開發方式選擇邏輯
- 所有任務都是可執行的工作流程，必須按步驟執行並與使用者互動

**工作流程 (Workflows)**
- `src/workflows/bdd-development.md` - 完整的 BDD 開發工作流程定義
- 整合 BMad 規劃階段與 BDD 驅動開發，支援混合開發策略

**模板系統 (Templates)**
- `src/templates/bdd-story-template.md` - BDD Story 檔案模板，使用 Handlebars 格式
- 支援動態生成包含完整 BDD 場景和技術需求的 Story 檔案

**版本適配 (Adapters)**
- `src/adapters/bmad-adapter.md` - BMad 版本適配器，支援 v4.x 到 v6.x 的動態適配
- 提供統一的指令介面，自動轉換不同版本的 BMad 指令格式

### Web Bundles

**AI 代理人配置**
- `web-bundles/agents/` - 標準 BMad 代理人的配置檔案
- `web-bundles/expansion-packs/` - 擴展包，包含遊戲開發、創意寫作等專業領域
- `web-bundles/teams/` - 團隊配置，定義不同開發場景的代理人組合

### 架構設計原則

1. **無縫整合** - 與 BMad 標準流程完全相容，不修改原有代理人
2. **靈活選擇** - 支援 BDD 和標準開發方式混用，使用者保有最終決策權
3. **場景驅動** - BDD 場景先於程式碼實作，所有技術決策基於場景推導
4. **版本適配** - 動態適配多個 BMad 版本，確保升級安全性
5. **模組化設計** - 每個組件職責明確，支援獨立測試和維護

## 開發工作流程

### BDD 開發流程
1. **BMad 規劃階段** - PM 建立 PRD，Architect 設計架構
2. **開發方式選擇** - Orchestrator 根據功能複雜度建議開發方式
3. **BDD Story 建立** - BDD-SM 基於場景撰寫完整 Story
4. **TDD 實作** - Dev 遵循 BDD 場景進行測試驅動開發
5. **品質確保** - QA 驗證所有 BDD 場景通過測試

### 功能複雜度判斷
- **使用 BDD 開發**: 複雜業務邏輯、使用者註冊/登入、購物車功能、多角色權限管理
- **使用標準開發**: 簡單 CRUD 功能、系統設定、報表產生、基礎設施功能

## 檔案結構重要說明

- **Story 檔案位置**: `docs/stories/[number].[title].md`
- **配置檔案**: `.bmad-extension.yaml` - 擴展配置和相容性設定
- **安裝腳本**: `scripts/install-to-project.sh` - 自動整合到 BMad 專案
- **測試檔案**: 所有測試位於 `tests/` 目錄，使用 Jest 框架

## 重要技術細節

### BDD Story 格式標準
所有 Story 檔案必須符合 ToDoListBDD 3.3.story.md 格式，包含：
- Story 標題和狀態
- BDD 場景 (Feature/Scenario/Given-When-Then)
- 驗收條件 (基於場景推導)
- 6 階段開發任務 (BDD 場景建立 → 技術需求推導 → TDD 實作 → 重構 → 驗證)

### Just-in-Time API 設計
API 設計基於 BDD 場景推導，避免過度工程：
- 只定義當前 Story 所需的 API 端點
- API 契約對應場景中的具體步驟
- 成功/錯誤回應與場景期望一致

### 版本相容性
擴展支援多個 BMad 版本：
- v4.x: 使用 `*agent`、`*task` 指令格式
- v5.x: 預期使用 `/load-agent`、`/execute-task` 格式
- v6.x: 預期使用插件系統 `/activate plugin:bdd-extension`

## 測試策略

### 測試類型
- **單元測試**: 個別組件功能測試
- **相容性測試**: 多 BMad 版本測試
- **整合測試**: 完整工作流程測試
- **E2E 測試**: BDD 場景端到端驗證

### 測試覆蓋率要求
- BDD 場景覆蓋率 > 90%
- 所有 BDD 測試通過率 = 100%
- 功能需求實現符合度 > 95%

此專案透過提供完整的 BDD 工具鏈，讓開發團隊能夠根據專案需求選擇最適合的開發方式，在保持 BMad 完整性的同時，獲得場景驅動開發的優勢。