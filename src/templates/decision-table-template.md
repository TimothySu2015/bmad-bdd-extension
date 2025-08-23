# Decision Table: {{story_title}}

**Corresponding Story**: `docs/stories/{{story_number}}.{{story_title}}.md`  
**Creation Date**: {{creation_date}}  
**BDD Scrum Master**: {{author}}

## Business Logic Overview

**Feature Description**: {{feature_description}}  
**Logic Complexity**: {{complexity_level}}  
**Main Decision Points**: {{decision_points}}

## Decision Table Matrix

### Conditions and Actions Definition

**Conditions**:
{{#conditions}}
- **{{condition_id}}**: {{condition_description}}
{{/conditions}}

**Actions**:
{{#actions}}  
- **{{action_id}}**: {{action_description}}
{{/actions}}

### Logic Rules Matrix

```
┌─────────────────────────────────────────────────────────────────────────┐
│ Conditions              │ {{#rules}} R{{rule_id}} │{{/rules}}
├─────────────────────────────────────────────────────────────────────────┤
{{#conditions}}
│ {{condition_description}} │ {{#values}} {{value}} │{{/values}}
{{/conditions}}
├─────────────────────────────────────────────────────────────────────────┤
│ Actions                 │         │         │         │         │
├─────────────────────────────────────────────────────────────────────────┤
{{#actions}}
│ {{action_description}}   │ {{#results}} {{result}} │{{/results}}
{{/actions}}
└─────────────────────────────────────────────────────────────────────────┘
```

### 規則說明

{{#rules}}
**Rule R{{rule_id}}**: {{rule_description}}
- **業務情境**: {{business_scenario}}
- **觸發條件**: {{trigger_conditions}}
- **預期結果**: {{expected_results}}
{{/rules}}

## BDD 場景對應關係

### 場景覆蓋矩陣

| BDD Scenario | 對應規則 | 覆蓋狀態 | 備註 |
|--------------|----------|----------|------|
{{#scenario_mapping}}
| {{scenario_name}} | {{covered_rules}} | {{coverage_status}} | {{notes}} |
{{/scenario_mapping}}

### 邏輯一致性檢查

**檢查項目**:
- [ ] 所有 Decision Table 規則都有對應的 BDD 場景
- [ ] BDD 場景的 Given 條件涵蓋 DT 的 Conditions  
- [ ] BDD 場景的 Then 結果符合 DT 的 Actions
- [ ] 沒有遺漏的邏輯分支
- [ ] 沒有多餘或重複的規則

## 測試案例設計指引

### 單元測試覆蓋

**必須測試的規則組合**:
{{#test_cases}}
- **測試案例 {{test_id}}**: 驗證 Rule R{{rule_id}}
  - **輸入條件**: {{input_conditions}}
  - **預期輸出**: {{expected_output}}
  - **測試類型**: {{test_type}}
{{/test_cases}}

### 整合測試建議

**BDD E2E 測試**:
- 基於每個 BDD 場景建立自動化測試
- 確保 Decision Table 的每個規則都被測試覆蓋
- 特別注意邊界條件和錯誤處理規則

## 實作指引

### 前端實作建議

**條件判斷邏輯**:
```javascript
// 基於 Decision Table 規則的前端邏輯範例
function {{function_name}}({{parameters}}) {
  {{#rules}}
  // Rule R{{rule_id}}: {{rule_description}}
  if ({{condition_logic}}) {
    return {{action_logic}};
  }
  {{/rules}}
}
```

### 後端實作建議  

**業務邏輯服務**:
```csharp
// 基於 Decision Table 規則的後端邏輯範例  
public {{return_type}} {{method_name}}({{parameters}})
{
  {{#rules}}
  // Rule R{{rule_id}}: {{rule_description}}
  if ({{condition_check}})
  {
    return {{action_execution}};
  }
  {{/rules}}
}
```

## 維護記錄

### 變更歷史

| 日期 | 版本 | 變更內容 | 變更原因 | 更新者 |
|------|------|----------|----------|--------|
| {{creation_date}} | 1.0 | 初始 Decision Table 建立 | Story 邏輯分析 | {{author}} |

### 一致性驗證記錄

**最近驗證**: {{last_validation_date}}
**驗證狀態**: {{validation_status}}
**發現問題**: {{issues_found}}
**解決狀態**: {{resolution_status}}

## 品質指標

### 邏輯覆蓋度
- **規則總數**: {{total_rules}} 個
- **BDD 場景覆蓋**: {{covered_scenarios}} 個
- **覆蓋率**: {{coverage_percentage}}%

### 複雜度分析
- **條件數量**: {{condition_count}} 個  
- **動作數量**: {{action_count}} 個
- **規則組合**: {{rule_combinations}} 種
- **複雜度等級**: {{complexity_rating}}

---

**注意事項**:
- 此 Decision Table 為業務邏輯的權威來源
- 任何 BDD 場景的修改都應先更新此表
- 定期執行 `*validate-story-consistency` 確保一致性
- 實作時必須完整覆蓋所有規則組合