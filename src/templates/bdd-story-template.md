# Story {{story_number}}: {{story_title}}

## Status

{{status}}

## Story

**As a** {{user_role}}，
**I want** {{desired_behavior}}，
**so that** {{business_value}}。

## Acceptance Criteria

{{#each acceptance_criteria}}
{{add @index 1}}. {{this}}
{{/each}}

## Tasks / Subtasks

**⚡ 業務功能 Story - 必須遵循 BDD 驅動流程**

### 階段 1: BDD 場景建立 (Story 第一步)

- [ ] 撰寫完整 BDD 場景涵蓋所有功能情境 (AC: {{acceptance_criteria_references}})
- [ ] 場景驗證：確保涵蓋主要使用情境、邊界條件和錯誤情況
- [ ] 場景品質檢查：具體、可測試、與功能需求一致

### 階段 2: 技術需求推導 (基於 BDD 場景)

- [ ] 從 BDD 場景推導後端技術需求 (AC: {{backend_related_criteria}})
  - [ ] 分析場景中的 API 需求：{{api_endpoints}}
  - [ ] 設計 CQRS Commands 和相應的 Handlers
  - [ ] 設計業務邏輯和資料處理
  - [ ] 定義錯誤處理和例外狀況
- [ ] 從 BDD 場景推導前端技術需求 (AC: {{frontend_related_criteria}})
  - [ ] 分析場景中的 UI 元件：{{ui_components}}
  - [ ] 設計元件基於場景互動
  - [ ] 設計狀態管理和事件處理
  - [ ] 設計無障礙功能和使用者體驗

### 階段 3: 測試先行 (TDD + BDD)

- [ ] 建立後端 BDD 測試 (Red Phase) (AC: {{backend_related_criteria}})
  - [ ] 建立 {{feature_name}}.feature 文件
  - [ ] 實作 {{feature_name}}Steps.cs 步驟定義
  - [ ] 運行測試確認失敗 (Red)
  - [ ] 驗證測試覆蓋所有業務場景
- [ ] 建立前端 BDD 測試 (Red Phase) (AC: {{frontend_related_criteria}})
  - [ ] 建立 {{feature_name_lowercase}}.feature 文件
  - [ ] 實作 {{feature_name_lowercase}}.steps.ts 步驟定義
  - [ ] 運行測試確認失敗 (Red)
  - [ ] 驗證測試覆蓋所有 UI 互動場景

### 階段 4: 最小實作 (Green Phase)

- [ ] 實作後端功能 (綠燈最小實作) (AC: {{backend_related_criteria}})
  - [ ] 建立 CQRS Commands 和相應的 Handlers
  - [ ] 實作業務邏輯和資料庫操作
  - [ ] 建立 API 控制器端點
  - [ ] 實作錯誤處理和驗證
  - [ ] 運行後端 BDD 測試確認通過 (Green)
- [ ] 實作前端功能 (綠燈最小實作) (AC: {{frontend_related_criteria}})
  - [ ] 建立 UI 元件基礎結構
  - [ ] 實作狀態管理和事件處理
  - [ ] 整合 API 呼叫和服務
  - [ ] 實作使用者互動和驗證
  - [ ] 運行前端 BDD 測試確認通過 (Green)
- [ ] 整合前後端功能 (AC: {{integration_criteria}})
  - [ ] 擴展服務和元件整合
  - [ ] 實作完整使用者流程
  - [ ] 處理載入狀態和錯誤處理
  - [ ] 運行整合測試確認所有場景通過

### 階段 5: 重構和增強 (Blue Phase)

- [ ] 優化用戶體驗和效能 (AC: {{performance_criteria}})
  - [ ] 實作進階功能和動畫效果
  - [ ] 優化效能瓶頸
  - [ ] 實作進階使用者選項
  - [ ] 加強錯誤處理和用戶回饋
- [ ] 程式碼重構和最佳化
  - [ ] 重構重複程式碼和改善架構
  - [ ] 優化資料庫操作和記憶體使用
  - [ ] 加強錯誤處理和邊界情況
  - [ ] 確保程式碼符合專案編碼標準

### 階段 6: 完整驗證 (AC: 全部)

- [ ] E2E BDD 測試執行
  - [ ] 運行完整的功能 E2E 測試
  - [ ] 驗證跨瀏覽器相容性
  - [ ] 測試效能和大量資料處理
- [ ] 回歸測試和品質確保
  - [ ] 確認不影響現有功能
  - [ ] 運行完整測試套件
  - [ ] 驗證所有驗收標準達成

## Dev Notes

### 依賴前一個故事

{{dependency_description}}

### BDD 測試場景框架

此故事基於以下 BDD 測試場景實作：

**主要測試場景：**

```gherkin
Feature: {{feature_name}}
  As a {{user_role}}
  I want to {{desired_behavior}}
  So that {{business_value}}

{{bdd_scenarios}}
```

### 架構設計考量 [Source: architecture.md]

{{architecture_design_details}}

### 前端元件設計 [Source: architecture.md]

{{frontend_component_design}}

### CSS 設計規範

{{css_design_specs}}

### 測試要求 [Source: bdd-testing-strategy.md]

{{testing_requirements}}

### 效能考量

{{performance_considerations}}

### Testing

**測試標準：** [Source: bdd-testing-strategy.md]

{{testing_standards}}

## Change Log

| Date | Version | Description | Author |
|------|---------|-------------|--------|
| {{creation_date}} | 1.0 | 初始故事建立，包含完整 BDD 場景框架和實作指導 | {{story_creator}} |

## Dev Agent Record

### Agent Model Used

{{agent_model}}

### Debug Log References

{{debug_log_references}}

### Completion Notes List

{{completion_notes}}

### File List

{{file_list}}

## QA Results

### Review Date: {{qa_review_date}}

### Reviewed By: {{qa_reviewer}}

### 功能實作評估

{{qa_assessment}}

### Gate Status

Gate: {{gate_status}} → {{gate_file_path}}