<!-- Powered by BDD Extension for BMad -->

# 建立 BDD Story 任務

## ⚠️ 任務執行規則 ⚠️

**這是可執行的工作流程 - 不是參考資料**

當此任務被調用時:
1. **必須按步驟執行** - 每個階段都必須完成
2. **必須與使用者互動** - 確認需求和驗證輸出
3. **必須產生實際檔案** - 在 docs/stories/ 建立 Story 檔案
4. **必須遵循 BDD 原則** - 場景先行，技術需求後導

## 任務目標

基於 BMad 的 PRD 和架構設計，建立包含完整 BDD 場景的 Story 檔案，遵循 ToDoListBDD 的完整工作流程。

## 階段 1: 環境檢查和文件載入

### 1.1 檢查專案結構
```bash
# 驗證必要檔案存在
[ -f "docs/prd.md" ] && echo "✅ PRD 文件存在" || echo "❌ 缺少 PRD 文件"
[ -f "docs/architecture.md" ] && echo "✅ 架構文件存在" || echo "❌ 缺少架構文件"
[ -d "docs/stories" ] || mkdir -p "docs/stories"
```

### 1.2 載入 BMad 規劃文件
- **讀取 PRD**: 載入 `docs/prd.md` 分析功能需求
- **讀取架構**: 載入 `docs/architecture.md` 了解技術架構
- **識別範圍**: 確定當前要建立的 Story 範圍

## 階段 2: 需求分析 (與使用者互動)

### 2.1 功能需求識別
**詢問使用者**:
```
請告訴我您要建立哪個功能的 BDD Story：

1. 從 PRD 中的功能需求選擇 (FR1, FR2, FR3...)
2. 或者直接描述功能需求

請輸入您的選擇：
```

### 2.2 需求分析和確認
基於使用者輸入，分析以下內容並**與使用者確認**:

**功能分析結果**:
- **使用者角色**: 誰會使用此功能？
- **核心價值**: 這個功能解決什麼問題？
- **使用情境**: 在什麼情況下使用？
- **成功標準**: 如何判斷功能成功？

**向使用者確認**: "以上分析是否正確？是否需要調整？"

## 階段 3: BDD 場景撰寫 (核心階段)

### 3.1 撰寫 BDD 場景
**遵循 ToDoListBDD 的場景格式**:

```gherkin
Feature: [功能名稱]
  As a [使用者角色]
  I want to [期望行為]
  So that [業務價值]

Background:
  Given [共同前置條件]
  And [應用程式環境設定]

Scenario: [主要成功場景]
  Given [前置條件]
  When [使用者操作]
  And [額外操作]
  Then [預期結果]
  And [額外驗證]
  And [狀態檢查]

Scenario: [邊界條件或錯誤場景]
  Given [錯誤前置條件]
  When [錯誤操作]
  Then [錯誤處理結果]
  And [錯誤訊息驗證]
  And [系統狀態保護]

Scenario: [額外使用情境場景]
  Given [特殊前置條件]
  When [特殊操作]
  Then [特殊結果驗證]
```

### 3.2 場景品質檢查
自我檢查清單:
- [ ] 場景涵蓋主要使用路徑
- [ ] 包含錯誤處理情況
- [ ] Given-When-Then 結構清晰
- [ ] 場景具體且可測試
- [ ] 與功能需求一致

**向使用者展示場景並確認**: "請檢查 BDD 場景是否符合您的預期"

## 階段 4: 技術需求推導

### 4.1 基於 BDD 場景推導技術需求

**前端需求 (從場景推導)**:
- **UI 元件**: 根據 When 步驟識別需要的介面元素
- **狀態管理**: 根據 Then 步驟識別狀態變化
- **事件處理**: 根據使用者操作識別事件
- **API 整合**: 根據資料操作識別 API 呼叫
- **錯誤處理**: 根據錯誤場景識別驗證需求

**後端需求 (從場景推導)**:
- **API 端點**: 根據前端整合需求設計 REST API
- **CQRS Command/Query**: 根據操作類型設計指令和查詢
- **驗證規則**: 根據錯誤場景設計驗證邏輯
- **資料模型**: 根據 Then 步驟推導資料結構
- **業務邏輯**: 根據場景流程設計服務層

### 4.2 Just-in-Time API 設計

**重要原則**: 只定義當前 Story 所需的 API

基於 BDD 場景設計 API 契約:

```markdown
# API 設計 (基於 BDD 場景)

## [HTTP Method] [API Path] 
**來源場景**: "[場景中的具體步驟]"

**請求格式**:
```json
{
  "field": "value"  // 來自場景輸入
}
```

**成功回應**:
```json  
{
  "field": "value",  // 對應場景 Then 步驟期望
  "status": "success"
}
```

**錯誤回應**:
```json
{
  "error": "ErrorType",
  "message": "具體錯誤訊息"  // 對應場景錯誤期望
}
```
```

## 階段 5: Story 檔案生成

### 5.1 使用 BDD Story 模板
載入並填寫 `templates/bdd-story-template.md`

### 5.2 生成完整 Story 檔案
**檔案路徑**: `docs/stories/[story-number].[story-title].md`

**必須使用 BDD Story 模板** (`templates/bdd-story-template.md`) 並填寫以下欄位:

**檔案內容結構** (符合 ToDoListBDD 3.3.story.md 格式):
```markdown
# Story [編號]: [功能標題]

## Status

Draft

## Story

**As a** [使用者角色]，
**I want** [期望行為]，
**so that** [業務價值]。

## Acceptance Criteria

1. [從 BDD 場景推導的驗收條件 1]
2. [從 BDD 場景推導的驗收條件 2]
...
[N]. [涵蓋所有場景的驗收條件 N]

## Tasks / Subtasks

**⚡ 業務功能 Story - 必須遵循 BDD 驅動流程**

### 階段 1: BDD 場景建立 (Story 第一步)

- [ ] 撰寫完整 BDD 場景涵蓋所有功能情境 (AC: [相關編號])
- [ ] 場景驗證：確保涵蓋主要使用情境、邊界條件和錯誤情況
- [ ] 場景品質檢查：具體、可測試、與功能需求一致

### 階段 2: 技術需求推導 (基於 BDD 場景)

- [ ] 從 BDD 場景推導後端技術需求 (AC: [後端相關編號])
- [ ] 從 BDD 場景推導前端技術需求 (AC: [前端相關編號])

### 階段 3-6: [標準 BDD 驅動開發流程]

## Dev Notes

### 依賴前一個故事

[描述與其他 Story 的依賴關係]

### BDD 測試場景框架

此故事基於以下 BDD 測試場景實作：

**主要測試場景：**

```gherkin
Feature: [功能名稱]
  As a [使用者角色]
  I want to [期望行為]
  So that [業務價值]

[完整的 BDD 場景]
```

### 架構設計考量 [Source: architecture.md]

[基於場景推導的架構設計細節]

## Change Log

| Date | Version | Description | Author |
|------|---------|-------------|--------|
| [今日日期] | 1.0 | 初始故事建立，包含完整 BDD 場景框架和實作指導 | BDD Scrum Master |

## Dev Agent Record

### Agent Model Used

[代理人模型資訊]

### Debug Log References

- [建立日期]: 完成 BDD Story 建立

### Completion Notes List

✅ **Story 結構完成**
- Story 標題和描述已定義
- BDD 場景框架已建立  
- 驗收條件已推導
- 開發任務已拆解

### File List

**新增檔案：**
- `docs/stories/[story-file].md`

## QA Results

### Review Date: [待審核]

### Reviewed By: [待指派]

### Gate Status

Gate: PENDING → [待建立 Gate 檔案]
```

### 5.3 檔案儲存和確認
1. **使用模板引擎填寫** `templates/bdd-story-template.md`
2. **儲存到正確路徑** `docs/stories/[number].[title].md`
3. **向使用者確認** 檔案建立成功和內容正確
4. **驗證格式相容性** 確保符合現有 Story 格式標準

## 階段 6: 後續整合指引

### 6.1 與 BMad Dev 代理人整合
告知使用者如何進行下一步:

```
✅ BDD Story 建立完成！檔案已符合 ToDoListBDD 格式標準！

生成的 Story 檔案: docs/stories/[story-file].md

後續開發步驟:
1. 審核 Story: 檢查生成的 Story 檔案內容和格式
2. 確認 Status: 預設為 "Draft"，審核通過後可更新
3. 切換到開發: *agent dev  
4. 開始實作: "請實作 docs/stories/[story-file].md"

BMad Dev 代理人會基於這個完整的 BDD Story 進行:
- 遵循 6 階段 BDD 驅動開發流程
- BDD 測試先行開發 (Red-Green-Refactor)
- API 實作 (基於場景設計的規格)
- 前端功能實作 (符合驗收條件)
- 確保所有 BDD 場景通過測試

格式相容性: ✅ 符合現有 3.3.story.md 的完整結構和格式標準
```

## 錯誤處理

### 常見錯誤和解決方案
1. **缺少 BMad 文件**: 提示使用者先完成 PM 和 Architect 階段
2. **需求不明確**: 引導使用者明確功能範圍
3. **場景過於複雜**: 建議拆分為多個較小的 Story
4. **技術架構不符**: 建議重新檢查 Architecture 文件

## 品質確保

### Story 完成檢查清單
- [ ] BDD 場景完整且可測試
- [ ] 技術需求與場景一致
- [ ] API 設計符合架構規範  
- [ ] 前後端需求平衡
- [ ] Story 檔案格式正確
- [ ] 與使用者確認需求理解正確

**只有通過所有檢查，才能標記 Story 為 Draft 完成狀態**