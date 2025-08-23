<!-- Powered by BDD Extension for BMad -->

# Create BDD Story Task

## ⚠️ Task Execution Rules ⚠️

**This is an executable workflow - not reference material**

When this task is invoked:
1. **Must execute step by step** - Each phase must be completed
2. **Must interact with user** - Confirm requirements and verify output
3. **Must generate actual files** - Create Story files in docs/stories/
4. **Must follow BDD principles** - Scenarios first, technical requirements derived later

## Task Objective

Based on BMad PRD and architecture design, create Story files containing complete BDD scenarios, following comprehensive BDD-driven workflow.

## Phase 1: Environment Check and Document Loading

### 1.1 Check Project Structure
```bash
# Verify required files exist
[ -f "docs/prd.md" ] && echo "✅ PRD file exists" || echo "❌ PRD file missing"
[ -f "docs/architecture.md" ] && echo "✅ Architecture file exists" || echo "❌ Architecture file missing"
[ -d "docs/stories" ] || mkdir -p "docs/stories"
```

### 1.2 Load BMad Planning Documents
**Load based on core-config.yaml settings**:
- **Read PRD**: 
  - If prdSharded=true: Load sharded files from `docs/prd/`
  - If prdSharded=false: Load `docs/prd.md`
- **Read Architecture**: 
  - If architectureSharded=true: Load sharded files from `docs/architecture/`
  - If architectureSharded=false: Load `docs/architecture.md`
- **Analyze Existing Stories**: Scan existing Stories in `docs/stories/`
- **Identify Scope**: Determine Story creation scope based on loading mode

## Phase 2: Requirements Analysis (User Interaction Mode Selection)

### 2.1 Work Mode Selection
**First ask user's preferred work mode**:
```
Please select BDD Story creation mode:

1. 📋 Interactive Mode - Step-by-step interactive guidance with detailed confirmation
2. ⚡ One-time Mode - Provide complete information at once, rapid generation

Please enter mode number (1 or 2):
```

### 2.2 Functional Requirements Identification (Based on Selected Mode)

#### Interactive Mode (Mode 1):
**Step-by-step guided inquiry**:
```
Please tell me which function's BDD Story you want to create:

1. Select from PRD functional requirements (FR1, FR2, FR3...)
2. Select from architecture document functional modules
3. Directly describe functional requirements

Please enter your selection:
```

**Subsequent Steps**: Conduct detailed requirements elicitation and step-by-step confirmation based on selection

#### One-time Mode (Mode 2):
**Smart generation based on existing project documents**:

**Step 1: Auto-load project documents**
```bash
# Automatically scan and load available documents
- Read PRD: docs/prd.md or docs/prd/ (sharded)
- Read Architecture: docs/architecture.md or docs/architecture/ (sharded)  
- Analyze existing Stories: existing files in docs/stories/
- Identify functional requirements: extract FR1, FR2, FR3... from PRD
```

**Step 2: Provide function list for selection**
```
Based on PRD analysis, discovered the following functional requirements:

Select from PRD functional requirements:
1. FR1: [Function name and description extracted from PRD]
2. FR2: [Function name and description extracted from PRD]  
3. FR3: [Function name and description extracted from PRD]
...

Or select from architecture modules:
A. [Module name]: [Module function description]
B. [Module name]: [Module function description]
...

Please select number or enter custom function name:
```

**Step 3: Smart supplement of missing information**
Only ask if PRD information is insufficient:
```
Auto-extracted from PRD:
✅ Function name: [Auto-extracted]
✅ User role: [Auto-extracted]  
✅ Core objective: [Auto-extracted]

Information that needs supplementing:
❓ Special business rules: [If there are special logic please explain, otherwise press Enter to skip]
❓ Technical constraint conditions: [If there are special constraints please explain, otherwise press Enter to skip]
```

### 2.3 Mode-specific Processing Flow

#### Interactive Mode Processing Flow:
1. Step-by-step detailed requirements elicitation
2. Confirm with user at each phase
3. Guide BDD scenario design thinking
4. Provide recommendations and best practices
5. Confirm Decision Table requirements

#### One-time Mode Processing Flow:
1. Auto-load and parse PRD, architecture documents
2. Extract functional requirements and provide selection list
3. Auto-generate BDD scenarios based on selected function
4. Intelligently judge Decision Table requirements based on complexity
5. Only ask for supplemental information when necessary
6. Rapidly generate complete and accurate Story

### 2.4 Requirements Analysis and Confirmation (Common to All Modes)
Based on user input and selected mode, analyze the following content:

**Function Analysis Results**:
- **User Role**: Who will use this function?
- **Core Value**: What problem does this function solve?
- **Usage Context**: In what situations is it used?
- **Success Criteria**: How to judge if the function is successful?

**Confirm with User**: "Is the above analysis correct? Does it need adjustment?"

## Phase 3: BDD Scenario Writing (Core Phase)

### 3.1 Write BDD Scenarios
**Follow standard BDD scenario format**:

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

### 3.3 Decision Table 智能分析 (新增)
**智能判斷是否需要 Decision Table**:
- 掃描 BDD 場景中的複雜邏輯（多個 Given 條件組合、複雜 When-Then 關係）
- 識別可能需要完整邏輯覆蓋的業務規則
- 如偵測到複雜邏輯，提示使用者是否建立 Decision Table

**如需建立 Decision Table**:
1. **建立檔案**: `docs/decision-tables/[story-number].[story-title].dt.md`
2. **分析邏輯**: 從 BDD 場景提取條件和動作
3. **建立矩陣**: 產生完整的條件-結果對應表
4. **初次一致性檢查**: 確保 DT 與 BDD 場景一致

### 3.4 場景與矩陣整合驗證
**雙重驗證機制**:
- BDD 場景 ↔ Decision Table 邏輯一致性檢查
- 向使用者確認整合結果是否正確
- 記錄 Decision Table 檔案路徑於 Story 中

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

**File Content Structure** (compatible with BMad Story format):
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

### Decision Table 邏輯矩陣

**Decision Table 檔案**: `docs/decision-tables/[story-number].[story-title].dt.md`

**業務邏輯完整性**:
- ✅ Decision Table 已建立並與 BDD 場景一致
- ✅ 所有邏輯分支已完整覆蓋
- ✅ 測試案例矩陣已驗證無誤

**DEV 實作指引**:
- **前端邏輯**: 參考 Decision Table 實作完整條件判斷
- **後端邏輯**: 基於 DT 規則實作業務邏輯  
- **測試案例**: 必須覆蓋 Decision Table 中所有規則組合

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
✅ BDD Story creation completed! Files comply with BMad Story format standards!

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

Format Compatibility: ✅ Complies with BMad Story complete structure and format standards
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