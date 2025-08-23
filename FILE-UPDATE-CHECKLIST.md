# BMad BDD Extension - 檔案更新檢查清單

## 🎯 目的

每次增加新功能或修改 BDD 擴展時，必須確保以下檔案同步更新，避免版本不一致導致的功能缺失問題。

## 📋 核心檔案更新清單

### 🔥 **必須更新的檔案** (Critical)

#### 1. **BDD 代理人核心檔案**
- 📁 `src/agents/bdd-sm.md` - BMad 標準代理人格式
- 📁 `src/claude-commands/bdd-sm.md` - Claude Code 斜線命令格式  
- 📁 `src/chatmodes/bdd-sm.chatmode.md` - GitHub Copilot Chatmode 格式

**⚠️ 重要**: 這三個檔案格式不同但內容相同，必須**同時更新**：
- `commands:` 區塊 - 新增命令定義
- `help-display-template:` 區塊 - 更新 help 顯示內容
- `dependencies:` 區塊 - 新增依賴檔案

#### 2. **配置檔案**
- 📁 `src/.bmad-extension.yaml` - 擴展配置，新增 tasks/templates 引用
- 📁 `src/package.json` - npm 配置，更新功能列表

### 🟡 **條件性更新檔案** (Conditional)

#### 3. **任務檔案** (新增功能時)
- 📁 `src/tasks/*.md` - 新功能的具體執行流程
- 範例：新增 Decision Table 功能時建立的檔案：
  - `src/tasks/validate-story-consistency.md`
  - `src/tasks/sync-bdd-from-dt.md`
  - `src/tasks/analyze-coverage.md`

#### 4. **模板檔案** (新增模板時)
- 📁 `src/templates/*.md` - 新功能需要的模板檔案
- 範例：`src/templates/decision-table-template.md`

#### 5. **安裝腳本** (安裝流程變更時)
- 📁 `src/scripts/install-to-project.ps1` - Windows 安裝腳本
- 📁 `src/scripts/install-to-project.sh` - Linux/Mac 安裝腳本

## 🔄 完整更新流程

### Step 1: 核心功能開發
1. 開發新的任務檔案 (`src/tasks/*.md`)
2. 開發新的模板檔案 (`src/templates/*.md`)
3. 測試功能邏輯

### Step 2: 代理人檔案同步 ⭐ **最容易遺漏**
```bash
# 檢查清單 - 三個檔案必須同時包含相同的功能
□ src/agents/bdd-sm.md - commands 區塊
□ src/claude-commands/bdd-sm.md - commands 區塊  
□ src/chatmodes/bdd-sm.chatmode.md - commands 區塊

□ src/agents/bdd-sm.md - help-display-template 區塊
□ src/claude-commands/bdd-sm.md - help-display-template 區塊
□ src/chatmodes/bdd-sm.chatmode.md - help-display-template 區塊

□ src/agents/bdd-sm.md - dependencies 區塊
□ src/claude-commands/bdd-sm.md - dependencies 區塊
□ src/chatmodes/bdd-sm.chatmode.md - dependencies 區塊
```

### Step 3: 配置檔案更新
```bash
□ src/.bmad-extension.yaml - provides.tasks 新增項目
□ src/.bmad-extension.yaml - provides.templates 新增項目
□ src/package.json - 更新功能描述
```

### Step 4: 安裝腳本驗證 (如有需要)
```bash
□ 檢查安裝腳本是否正確複製新檔案
□ 檢查驗證清單是否包含新檔案
```

### Step 5: 完整測試
```bash
□ 本機開發環境測試
□ 安裝腳本測試 (重新安裝)
□ 功能展示測試 (*help 命令檢查)
```

## 🚨 常見錯誤與檢查點

### ❌ 最常見的錯誤
1. **格式混淆**：將 BMad 代理人格式複製到 Claude Code 斜線命令位置
2. **部分更新**：只更新一個代理人檔案，忘記其他兩個
3. **help 內容不同步**：各檔案的 help 顯示內容不一致

### ✅ 快速檢查命令
```bash
# 檢查所有 bdd-sm 檔案是否包含新功能
cd bmad-bdd-extension
grep -r "新功能關鍵字" src/agents/bdd-sm.md src/claude-commands/bdd-sm.md src/chatmodes/bdd-sm.chatmode.md

# 檢查 Decision Table 功能範例
grep -r "Decision Table" src/agents/bdd-sm.md src/claude-commands/bdd-sm.md src/chatmodes/bdd-sm.chatmode.md
```

## 📁 檔案關係圖

```
BMad BDD Extension
├── 開發環境檔案
│   ├── src/agents/bdd-sm.md              (BMad 代理人格式)
│   ├── src/claude-commands/bdd-sm.md     (Claude Code 格式) 
│   ├── src/chatmodes/bdd-sm.chatmode.md  (Copilot 格式)
│   ├── src/tasks/*.md                    (功能實作)
│   └── src/templates/*.md                (模板檔案)
│
└── 部署後檔案位置
    ├── .bmad-core/agents/bdd-sm.md           ← 來自 src/agents/
    ├── .claude/commands/BMad/agents/bdd-sm.md ← 來自 src/claude-commands/
    ├── .github/chatmodes/bdd-sm.chatmode.md  ← 來自 src/chatmodes/
    ├── .bmad-core/tasks/*.md                 ← 來自 src/tasks/
    └── .bmad-core/templates/*.md             ← 來自 src/templates/
```

## 🎯 檢查範本

新功能 `[功能名稱]` 更新檢查：

```
□ 功能開發完成
□ src/agents/bdd-sm.md - 包含 [功能名稱] 命令
□ src/claude-commands/bdd-sm.md - 包含 [功能名稱] 命令
□ src/chatmodes/bdd-sm.chatmode.md - 包含 [功能名稱] 命令
□ src/.bmad-extension.yaml - 已更新 provides 區塊
□ 安裝腳本測試通過
□ *help 命令顯示正確
□ 功能運行正常
```

---

**重要提醒**: 每次功能更新後，務必執行完整的重新安裝測試，確保 Decision Table 等所有功能都能正確顯示！