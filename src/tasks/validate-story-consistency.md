# Validate Story Consistency Task

## ⚠️ Task Execution Rules ⚠️

**This is an executable workflow - not reference material**

When this task is invoked:
1. **Must verify BDD ↔ Decision Table complete consistency**
2. **Must identify and report all discrepancies**
3. **Must provide specific remediation recommendations**
4. **Must confirm consistency status with user**

## Task Objective

Check consistency between BDD scenarios and Decision Table to ensure both representations accurately describe the same business logic with complete alignment.

## 階段 1: 文件載入和初步檢查

### 1.1 載入相關文件
**必需文件**:
- **BDD Story**: `docs/stories/[story-id].[title].md`
- **Decision Table**: `docs/decision-tables/[story-id].[title].dt.md`

**初步驗證**:
```bash
# 檢查文件存在性
[ -f "docs/stories/[story-id].md" ] && echo "✅ BDD Story 存在" || echo "❌ BDD Story 遺失"
[ -f "docs/decision-tables/[story-id].dt.md" ] && echo "✅ Decision Table 存在" || echo "❌ Decision Table 遺失"
```

**如果任一文件遺失**: 停止執行，建議先建立缺失文件

### 1.2 解析 BDD 場景結構
從 Story 文件提取:
```markdown
## 解析的 BDD 場景結構
**Feature**: [功能描述]

**場景列表**:
1. **Scenario**: [場景名稱]
   - **Given**: [前置條件列表]
   - **When**: [觸發動作列表]  
   - **Then**: [預期結果列表]

2. **Scenario**: [場景名稱 2]
   - **Given**: [前置條件列表]
   - **When**: [觸發動作列表]
   - **Then**: [預期結果列表]

[...繼續所有場景]
```

### 1.3 解析 Decision Table 結構
從 Decision Table 文件提取:
```markdown
## 解析的 Decision Table 結構
**Conditions (輸入條件)**:
- C1: [條件名稱]
- C2: [條件名稱]
- [...]

**Actions (輸出動作)**:
- A1: [動作名稱]
- A2: [動作名稱]
- [...]

**Rules (規則矩陣)**:
| Rule | C1 | C2 | ... | A1 | A2 | ... |
|------|----|----|-----|----|----|-----|
| R1   | Y  | N  | ... | X  | -  | ... |
| R2   | N  | Y  | ... | -  | X  | ... |
| [...] |    |    |     |    |    |     |
```

## 階段 2: 一致性檢查分析

### 2.1 條件映射檢查
**檢查 BDD Given ↔ DT Conditions**:

| BDD Given 條件 | 對應 DT Condition | 映射狀態 | 備註 |
|---------------|------------------|----------|------|
| [Given 1] | [Condition 1] | ✅ 完全對應 | - |
| [Given 2] | [Condition 2] | ⚠️ 部分對應 | [說明差異] |
| [Given 3] | - | ❌ 無對應 | 缺少 DT 條件 |
| - | [Condition N] | ❌ 無對應 | 缺少 BDD 條件 |

### 2.2 動作映射檢查
**檢查 BDD Then ↔ DT Actions**:

| BDD Then 結果 | 對應 DT Action | 映射狀態 | 備註 |
|--------------|----------------|----------|------|
| [Then 1] | [Action 1] | ✅ 完全對應 | - |
| [Then 2] | [Action 2] | ⚠️ 部分對應 | [說明差異] |
| [Then 3] | - | ❌ 無對應 | 缺少 DT 動作 |
| - | [Action N] | ❌ 無對應 | 缺少 BDD 結果 |

### 2.3 邏輯流程檢查
**檢查 BDD Scenarios ↔ DT Rules**:

| BDD Scenario | 涵蓋 DT Rules | 一致性狀態 | 問題描述 |
|-------------|---------------|-----------|----------|
| Scenario 1 | R1, R2 | ✅ 完全一致 | - |
| Scenario 2 | R3 | ⚠️ 部分一致 | [具體差異] |
| Scenario 3 | - | ❌ 無對應規則 | 缺少 DT 規則支援 |
| - | R4, R5 | ❌ 無對應場景 | 缺少 BDD 場景 |

## 階段 3: 不一致問題分析

### 3.1 問題分類統計
```markdown
## 一致性檢查結果

### 📊 統計摘要
- **總 BDD 場景數**: [N] 個
- **總 DT 規則數**: [M] 個
- **完全一致**: [X] 項
- **部分一致**: [Y] 項  
- **不一致**: [Z] 項

### ⚠️ 發現的不一致問題

#### 類型 1: 條件不匹配 ([數量] 個)
1. **BDD Given**: "[具體 Given 描述]"
   - **DT Condition**: "[對應條件或 '無']"
   - **問題**: [具體描述差異]
   - **影響**: [對邏輯的影響]

#### 類型 2: 結果不匹配 ([數量] 個)
1. **BDD Then**: "[具體 Then 描述]"
   - **DT Action**: "[對應動作或 '無']"
   - **問題**: [具體描述差異]
   - **影響**: [對邏輯的影響]

#### 類型 3: 規則覆蓋不完整 ([數量] 個)
1. **未覆蓋的 DT Rule**: [Rule ID]
   - **Rule 描述**: [條件組合 → 動作組合]
   - **缺少對應 BDD 場景**: [需要的場景描述]

#### 類型 4: 多餘的 BDD 場景 ([數量] 個)
1. **多餘場景**: "[場景名稱]"
   - **場景邏輯**: [Given-When-Then]
   - **問題**: 無對應的 DT 規則支援
```

## 階段 4: 修復建議生成

### 4.1 針對性修復建議
**對於每個發現的不一致問題，提供具體修復建議**:

```markdown
## 🔧 修復建議

### 修復建議 1: [問題類型]
**問題**: [具體問題描述]
**建議修復方案**:
1. **選項 A - 修改 BDD 場景**:
   - 調整 Given: "[舊] → [新]"
   - 調整 Then: "[舊] → [新]"
   - 修復後場景: [完整修復後場景]

2. **選項 B - 修改 Decision Table**:
   - 調整 Condition: "[舊] → [新]"
   - 調整 Action: "[舊] → [新]" 
   - 新增 Rule: [新規則描述]

**推薦方案**: [A/B] - [推薦理由]

### 修復建議 2: [問題類型]
[...繼續所有修復建議]
```

### 4.2 修復優先級排序
```markdown
## 📅 修復優先級

### 🔴 高優先級 (必須立即修復)
- [ ] [問題描述] - [修復建議]
- [ ] [問題描述] - [修復建議]

### 🟡 中優先級 (建議修復)  
- [ ] [問題描述] - [修復建議]
- [ ] [問題描述] - [修復建議]

### 🟢 低優先級 (可選修復)
- [ ] [問題描述] - [修復建議]
```

## 階段 5: 使用者確認和後續行動

### 5.1 使用者確認檢查結果
**向使用者呈現檢查結果**:
```
=== BDD ↔ Decision Table 一致性檢查完成 ===

檢查結果摘要:
✅ 一致項目: [N] 個
⚠️ 部分一致: [M] 個  
❌ 不一致: [K] 個

詳細報告已生成 (如上)

請確認:
1. 檢查結果是否符合您的預期?
2. 是否需要立即進行修復?
3. 您偏好修改 BDD 場景還是 Decision Table?

請回應: [您的選擇和指示]
```

### 5.2 後續行動建議
根據使用者回應:

**如果選擇立即修復**:
```
建議後續步驟:
1. 先處理高優先級問題
2. 使用 *sync-bdd-from-dt 從 DT 重新生成場景
3. 或使用編輯工具手動調整 BDD 場景  
4. 修復完成後重新執行 *validate-story-consistency 驗證
```

**如果選擇稍後修復**:
```
已記錄一致性問題，建議:
1. 將修復任務加入 Story 的 Tasks 清單
2. 在開發實作前完成一致性修復
3. 定期執行一致性檢查
```

## 階段 6: 報告生成和存檔

### 6.1 生成一致性檢查報告
**建立報告檔案**: `docs/consistency-reports/[story-id]-consistency-check-[date].md`

**報告內容**:
```markdown
# BDD ↔ Decision Table 一致性檢查報告

**Story**: [Story 標題]
**檢查日期**: [今日日期]  
**檢查者**: BDD Scrum Master
**Story 檔案**: docs/stories/[story-id].md
**Decision Table 檔案**: docs/decision-tables/[story-id].dt.md

## 執行摘要
[一致性檢查結果摘要]

## 詳細分析
[完整的一致性分析結果]

## 修復建議
[所有修復建議]

## 後續行動
[使用者確認的後續計劃]

---
產生時間: [時間戳]
檢查工具: BMad BDD Extension v1.1.0
```

### 6.2 更新 Story 記錄
在 Story 檔案的 Change Log 中加入:
```markdown
| [今日] | [版本] | BDD ↔ DT 一致性檢查完成，發現 [N] 個不一致問題 | BDD Scrum Master |
```

## 錯誤處理

### 常見錯誤和解決方案
1. **Decision Table 格式錯誤**: 提供格式修正建議
2. **BDD 場景解析失敗**: 檢查場景格式，提供修正建議
3. **檔案無法讀取**: 檢查檔案權限和路徑
4. **邏輯映射複雜**: 建議拆分複雜邏輯或簡化規則

## 品質確保

### 檢查完成清單
- [ ] 所有 BDD Given 條件都有對應的 DT Conditions
- [ ] 所有 BDD Then 結果都有對應的 DT Actions  
- [ ] 所有 DT Rules 都有對應的 BDD Scenarios
- [ ] 不存在多餘的 BDD 場景或 DT 規則
- [ ] 使用者已確認檢查結果和後續計劃
- [ ] 一致性報告已正確生成和存檔

**只有通過所有檢查，才能標記一致性驗證為完成狀態**