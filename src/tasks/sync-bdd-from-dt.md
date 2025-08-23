# Sync BDD Scenarios from Decision Table Task

## ⚠️ Task Execution Rules ⚠️

**This is an executable workflow - not reference material**

When this task is invoked:
1. **Use Decision Table as sole source of truth**
2. **Completely regenerate BDD scenarios**
3. **Must confirm each generated scenario with user**
4. **Must synchronously update related AC and Tasks**

## Task Objective

Based on Decision Table's complete logic matrix, regenerate or adjust BDD scenarios to ensure BDD scenarios fully comply with business logic defined in Decision Table.

## 階段 1: Decision Table 分析

### 1.1 載入和解析 Decision Table
**讀取檔案**: `docs/decision-tables/[story-id].dt.md`

**解析結構**:
```markdown
提取的 Decision Table 結構:
- Conditions: [條件列表]
- Rules: [規則組合]  
- Actions: [動作列表]
- 業務邏輯映射: [條件 → 動作關係]
```

### 1.2 邏輯分析
**分析每個 Rule**:
- **Rule R[N]**: [條件組合] → [對應動作]
- **業務情境**: [此規則代表的使用場景]
- **優先級**: [主要流程/邊界條件/錯誤處理]

## 階段 2: BDD 場景生成策略

### 2.1 場景分類規劃
**根據 Decision Table 規則分類**:

```markdown
### 主要成功場景 (Primary Success Scenarios)
Rules: [符合正常流程的規則編號]
場景數量: [N] 個

### 替代流程場景 (Alternative Flow Scenarios)  
Rules: [特殊條件但成功的規則編號]
場景數量: [M] 個

### 錯誤處理場景 (Error Handling Scenarios)
Rules: [錯誤條件的規則編號]  
場景數量: [K] 個

### 邊界條件場景 (Boundary Condition Scenarios)
Rules: [邊界值的規則編號]
場景數量: [L] 個
```

### 2.2 場景命名策略
**基於 Rule 生成有意義的場景名稱**:
- Rule R1 → "成功案例 - [主要條件描述]"
- Rule R2 → "替代流程 - [特殊條件描述]"
- Rule R3 → "錯誤處理 - [錯誤條件描述]"

## 階段 3: BDD 場景生成

### 3.1 逐 Rule 生成場景
**對每個 Decision Table Rule 生成對應場景**:

```gherkin
# 基於 Rule R[N] 生成
Scenario: [基於規則的場景名稱]
  # Given 條件 (從 DT Conditions 推導)
  Given [條件1] 
  And [條件2]
  And [條件N]
  
  # When 操作 (統一的使用者操作)
  When [使用者執行操作]
  
  # Then 結果 (從 DT Actions 推導)
  Then [動作1]
  And [動作2]
  And [動作N]
```

### 3.2 場景品質確保
**每個生成的場景必須檢查**:
- [ ] Given 條件完全對應 DT Rule 的條件組合
- [ ] Then 結果完全對應 DT Rule 的動作組合
- [ ] 場景描述清晰且可測試
- [ ] 場景名稱反映業務意圖

### 3.3 場景整合和優化
**優化生成的場景集**:
- **合併相似場景**: 避免重複的測試邏輯
- **提取 Background**: 共同的前置條件
- **排序場景**: 主要流程 → 替代流程 → 錯誤處理

## 階段 4: 使用者確認和調整

### 4.1 逐場景確認
**向使用者展示每個生成的場景**:

```markdown
=== 場景確認 ===

基於 Decision Table Rule R[N] 生成的場景:

```gherkin
Scenario: [場景名稱]
  Given [條件列表]
  When [操作]
  Then [結果列表]
```

對應的 Decision Table 邏輯:
- 條件: [條件組合]
- 動作: [動作組合]

此場景是否符合您的期望？ (y/n/m)
y = 確認使用
n = 跳過此場景  
m = 需要修改
```

### 4.2 場景修改支援
**如使用者選擇修改**:
- 允許調整場景描述
- 允許調整 Given 條件表述
- 允許調整 Then 結果表述
- **但必須保持與 DT 邏輯一致**

## 階段 5: Story 檔案更新

### 5.1 替換 BDD 場景部分
**完全替換 Story 中的 BDD 場景**:

```markdown
### BDD Testing Scenarios

**⚠️ 以下場景基於 Decision Table 重新生成，確保邏輯完整性**

```gherkin
Feature: [功能名稱]
  As a [使用者角色]
  I want to [期望行為]  
  So that [業務價值]

Background:
  [共同前置條件]

[所有生成和確認的場景]
```
```

### 5.2 同步更新 Acceptance Criteria
**基於新的 BDD 場景重新生成 AC**:

```markdown
## Acceptance Criteria

**基於 Decision Table 邏輯重新生成**:

1. [從主要成功場景推導的 AC 1]
2. [從替代流程場景推導的 AC 2]  
3. [從錯誤處理場景推導的 AC 3]
...
[N]. [確保涵蓋所有 DT 規則的 AC N]
```

### 5.3 更新開發任務
**調整開發任務反映新的邏輯需求**:

```markdown  
### 階段 1: BDD 場景建立 ✅ (已基於 DT 重新生成)
- [x] 基於 Decision Table 重新生成完整 BDD 場景
- [x] 確保 100% 規則覆蓋  
- [x] 場景品質驗證完成

### 階段 2: 技術需求推導 (需要重新檢視)
- [ ] 重新檢視後端技術需求 (基於新的 BDD 場景)
- [ ] 重新檢視前端技術需求 (基於新的邏輯需求)
- [ ] 更新 API 設計 (反映 DT 的完整邏輯)
```

## 階段 6: 驗證和記錄

### 6.1 一致性最終驗證
**執行完整的一致性檢查**:
- [ ] 每個 DT Rule 都有對應的 BDD 場景
- [ ] BDD 場景的邏輯與 DT 完全一致
- [ ] 沒有遺漏的邏輯分支
- [ ] 沒有多餘的場景

### 6.2 更新變更記錄
```markdown
## Change Log
| Date | Version | Description | Author |  
|------|---------|-------------|--------|
| [今日] | [版本+1] | 基於 Decision Table 重新生成 BDD 場景，確保邏輯完整性和一致性 | BDD Scrum Master |

## Sync Record
### BDD Scenarios Sync: [今日日期]
- 🔄 完全基於 Decision Table 重新生成
- ✅ Decision Table 規則 100% 覆蓋
- ✅ BDD 場景與 DT 邏輯完全一致
- ✅ Acceptance Criteria 已同步更新
- ✅ 開發任務已相應調整
```

## 階段 7: 完成報告

### 7.1 生成同步報告
```markdown
🔄 BDD 場景同步完成！

📊 同步統計:
- Decision Table 規則總數: [N] 個
- 生成 BDD 場景總數: [M] 個  
- 場景覆蓋率: 100%
- 使用者確認場景: [K] 個
- 修改調整場景: [L] 個

🎯 品質保證:
- ✅ 邏輯一致性: 100% 符合 Decision Table
- ✅ 場景完整性: 涵蓋所有業務規則
- ✅ 測試可執行性: 所有場景具體可測
- ✅ 業務可理解性: 場景描述清晰

📁 更新內容:
- BDD Testing Scenarios: 完全重新生成
- Acceptance Criteria: 基於新場景更新
- Dev Tasks: 反映新邏輯需求
- Change Log: 記錄同步過程

後續建議:
- 可執行 *validate-story-consistency 驗證同步結果
- 建議 Dev 團隊重新檢視技術實作需求
- 可執行 *derive-technical-specs 更新技術規格
```

## 錯誤處理

### 常見問題和解決方案
1. **Decision Table 不存在**: 停止執行，建議先建立 DT
2. **Decision Table 格式錯誤**: 提供格式修正建議
3. **規則過於複雜**: 建議拆分 DT 或簡化邏輯
4. **使用者拒絕大部分場景**: 建議重新檢討 DT 設計

## 品質確保

### 同步完成檢查清單
- [ ] 所有 Decision Table 規則都已轉換為 BDD 場景
- [ ] 生成的場景邏輯與 DT 完全一致
- [ ] 使用者已確認所有關鍵場景
- [ ] Acceptance Criteria 已同步更新
- [ ] Dev Tasks 已反映新的邏輯需求
- [ ] 變更記錄已完整記載

**只有通過所有檢查，才能標記同步完成**