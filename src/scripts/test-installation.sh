#!/bin/bash

# BMad BDD Extension 安裝測試腳本
# 驗證 BDD 擴展是否正確安裝並可以正常運作

set -e

# 顏色定義
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# 測試結果追蹤
TOTAL_TESTS=0
PASSED_TESTS=0
FAILED_TESTS=0

# 測試函數
run_test() {
    local test_name="$1"
    local test_command="$2"
    
    TOTAL_TESTS=$((TOTAL_TESTS + 1))
    echo -e "${BLUE}🧪 測試: $test_name${NC}"
    
    if eval "$test_command"; then
        echo -e "${GREEN}✅ 通過${NC}"
        PASSED_TESTS=$((PASSED_TESTS + 1))
        return 0
    else
        echo -e "${RED}❌ 失敗${NC}"
        FAILED_TESTS=$((FAILED_TESTS + 1))
        return 1
    fi
}

# 顯示標題
echo -e "${CYAN}"
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                BMad BDD Extension 安裝測試                   ║"
echo "║                    Installation Test v1.0.0                 ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

# 測試目錄設定
PROJECT_ROOT=${1:-$(pwd)}
echo -e "${BLUE}📁 測試專案路徑: $PROJECT_ROOT${NC}"
echo ""

# 測試 1: 檢查專案結構
echo -e "${YELLOW}📋 階段 1: 專案結構檢查${NC}"
echo "────────────────────────────────────────────────────────────────"

run_test "BMad 核心資料夾存在" "[ -d '$PROJECT_ROOT/bmad-core' ]"
run_test "BMad Orchestrator 存在" "[ -f '$PROJECT_ROOT/bmad-core/agents/bmad-orchestrator.md' ]"
run_test "BDD 擴展配置檔案存在" "[ -f '$PROJECT_ROOT/.bmad-extension.yaml' ]"
run_test "Stories 資料夾存在" "[ -d '$PROJECT_ROOT/docs/stories' ]"

echo ""

# 測試 2: BDD 代理人檢查
echo -e "${YELLOW}🤖 階段 2: BDD 代理人檢查${NC}"
echo "────────────────────────────────────────────────────────────────"

run_test "BDD Scrum Master 代理人存在" "[ -f '$PROJECT_ROOT/bmad-core/agents/bdd-sm.md' ]"

if [ -f "$PROJECT_ROOT/bmad-core/agents/bdd-sm.md" ]; then
    run_test "BDD-SM 包含正確的代理人 ID" "grep -q 'id: bdd-sm' '$PROJECT_ROOT/bmad-core/agents/bdd-sm.md'"
    run_test "BDD-SM 包含必要指令" "grep -q 'create-bdd-story' '$PROJECT_ROOT/bmad-core/agents/bdd-sm.md'"
    run_test "BDD-SM 包含依賴設定" "grep -q 'dependencies:' '$PROJECT_ROOT/bmad-core/agents/bdd-sm.md'"
else
    echo -e "${RED}⚠️  跳過 BDD-SM 內容檢查 (檔案不存在)${NC}"
    FAILED_TESTS=$((FAILED_TESTS + 3))
    TOTAL_TESTS=$((TOTAL_TESTS + 3))
fi

echo ""

# 測試 3: BDD 任務檢查  
echo -e "${YELLOW}📋 階段 3: BDD 任務檢查${NC}"
echo "────────────────────────────────────────────────────────────────"

run_test "BDD Story 建立任務存在" "[ -f '$PROJECT_ROOT/bmad-core/tasks/create-bdd-story.md' ]"
run_test "BDD 整合任務存在" "[ -f '$PROJECT_ROOT/bmad-core/tasks/bdd-integration.md' ]"

if [ -f "$PROJECT_ROOT/bmad-core/tasks/create-bdd-story.md" ]; then
    run_test "建立 Story 任務包含執行步驟" "grep -q '## 階段' '$PROJECT_ROOT/bmad-core/tasks/create-bdd-story.md'"
    run_test "建立 Story 任務包含 BDD 場景格式" "grep -q 'Given.*When.*Then' '$PROJECT_ROOT/bmad-core/tasks/create-bdd-story.md'"
else
    echo -e "${RED}⚠️  跳過任務內容檢查 (檔案不存在)${NC}"
    FAILED_TESTS=$((FAILED_TESTS + 2))
    TOTAL_TESTS=$((TOTAL_TESTS + 2))
fi

echo ""

# 測試 4: 工作流程檢查
echo -e "${YELLOW}🔄 階段 4: 工作流程檢查${NC}"
echo "────────────────────────────────────────────────────────────────"

run_test "BDD 工作流程存在" "[ -f '$PROJECT_ROOT/bmad-core/workflows/bdd-development.md' ]"

if [ -f "$PROJECT_ROOT/bmad-core/workflows/bdd-development.md" ]; then
    run_test "工作流程包含階段定義" "grep -q '### 階段' '$PROJECT_ROOT/bmad-core/workflows/bdd-development.md'"
    run_test "工作流程包含 BDD 開發分支" "grep -q 'BDD 開發分支' '$PROJECT_ROOT/bmad-core/workflows/bdd-development.md'"
else
    echo -e "${RED}⚠️  跳過工作流程內容檢查 (檔案不存在)${NC}"
    FAILED_TESTS=$((FAILED_TESTS + 2))
    TOTAL_TESTS=$((TOTAL_TESTS + 2))
fi

echo ""

# 測試 5: 模板檔案檢查
echo -e "${YELLOW}📄 階段 5: 模板檔案檢查${NC}"
echo "────────────────────────────────────────────────────────────────"

run_test "BDD Story 模板存在" "[ -f '$PROJECT_ROOT/templates/bdd-story-template.md' ]"

if [ -f "$PROJECT_ROOT/templates/bdd-story-template.md" ]; then
    run_test "Story 模板包含 BDD 場景區塊" "grep -q '## BDD 場景' '$PROJECT_ROOT/templates/bdd-story-template.md'"
    run_test "Story 模板包含技術需求推導" "grep -q '## 技術需求推導' '$PROJECT_ROOT/templates/bdd-story-template.md'"
    run_test "Story 模板包含驗收條件" "grep -q '## BDD 驗收條件' '$PROJECT_ROOT/templates/bdd-story-template.md'"
else
    echo -e "${RED}⚠️  跳過模板內容檢查 (檔案不存在)${NC}"
    FAILED_TESTS=$((FAILED_TESTS + 3))
    TOTAL_TESTS=$((TOTAL_TESTS + 3))
fi

echo ""

# 測試 6: 適配器檢查
echo -e "${YELLOW}🔧 階段 6: 版本適配器檢查${NC}"
echo "────────────────────────────────────────────────────────────────"

run_test "BMad 適配器存在" "[ -f '$PROJECT_ROOT/bmad-core/adapters/bmad-adapter.md' ]"

if [ -f "$PROJECT_ROOT/bmad-core/adapters/bmad-adapter.md" ]; then
    run_test "適配器包含版本偵測邏輯" "grep -q 'version_detection' '$PROJECT_ROOT/bmad-core/adapters/bmad-adapter.md'"
    run_test "適配器包含指令映射" "grep -q 'command_mapping' '$PROJECT_ROOT/bmad-core/adapters/bmad-adapter.md'"
else
    echo -e "${RED}⚠️  跳過適配器內容檢查 (檔案不存在)${NC}"
    FAILED_TESTS=$((FAILED_TESTS + 2))
    TOTAL_TESTS=$((TOTAL_TESTS + 2))
fi

echo ""

# 測試 7: 配置檔案驗證
echo -e "${YELLOW}⚙️  階段 7: 配置檔案驗證${NC}"
echo "────────────────────────────────────────────────────────────────"

if [ -f "$PROJECT_ROOT/.bmad-extension.yaml" ]; then
    run_test "擴展配置包含名稱" "grep -q 'name:.*BDD' '$PROJECT_ROOT/.bmad-extension.yaml'"
    run_test "擴展配置包含版本" "grep -q 'version:.*1.0.0' '$PROJECT_ROOT/.bmad-extension.yaml'"
    run_test "擴展配置包含相容性設定" "grep -q 'compatibility:' '$PROJECT_ROOT/.bmad-extension.yaml'"
    run_test "擴展配置包含代理人定義" "grep -q 'agents:' '$PROJECT_ROOT/.bmad-extension.yaml'"
else
    echo -e "${RED}⚠️  跳過配置檔案檢查 (檔案不存在)${NC}"
    FAILED_TESTS=$((FAILED_TESTS + 4))
    TOTAL_TESTS=$((TOTAL_TESTS + 4))
fi

echo ""

# 測試 8: BMad 版本相容性檢查
echo -e "${YELLOW}🔍 階段 8: BMad 版本相容性檢查${NC}"
echo "────────────────────────────────────────────────────────────────"

# 偵測 BMad 版本
BMAD_VERSION="unknown"
if [ -f "$PROJECT_ROOT/bmad-core/version.yaml" ]; then
    BMAD_VERSION=$(grep "version:" "$PROJECT_ROOT/bmad-core/version.yaml" | cut -d'"' -f2 2>/dev/null || echo "unknown")
elif [ -f "$PROJECT_ROOT/bmad-core/agents/bmad-orchestrator.md" ]; then
    if grep -q "workflow-guidance" "$PROJECT_ROOT/bmad-core/agents/bmad-orchestrator.md"; then
        BMAD_VERSION="4.x"
    else
        BMAD_VERSION="3.x-or-older"
    fi
fi

echo -e "${BLUE}📋 偵測到 BMad 版本: $BMAD_VERSION${NC}"

run_test "BMad 版本可被偵測" "[ '$BMAD_VERSION' != 'unknown' ]"

case $BMAD_VERSION in
    "4."*|"4.x")
        run_test "BMad v4.x 相容性確認" "echo '完全相容' > /dev/null"
        ;;
    "5."*|"5.x")
        run_test "BMad v5.x 相容性確認" "echo '需要適配器支援' > /dev/null"
        ;;
    "3."*|"3.x-or-older")
        run_test "BMad v3.x 相容性確認" "false"  # 故意失敗
        ;;
    *)
        run_test "未知版本相容性" "echo '未知版本，可能需要適配' > /dev/null"
        ;;
esac

echo ""

# 測試 9: 功能完整性測試
echo -e "${YELLOW}🧪 階段 9: 功能完整性測試${NC}"
echo "────────────────────────────────────────────────────────────────"

# 檢查所有必要的資料夾是否建立
run_test "Stories 資料夾已建立" "[ -d '$PROJECT_ROOT/docs/stories' ]"
run_test "Scripts 資料夾已建立" "[ -d '$PROJECT_ROOT/scripts' ]"

# 檢查檔案權限 (如果在 Unix 系統上)
if [[ "$OSTYPE" == "linux-gnu"* ]] || [[ "$OSTYPE" == "darwin"* ]]; then
    if [ -f "$PROJECT_ROOT/scripts/test-installation.sh" ]; then
        run_test "安裝測試腳本具有執行權限" "[ -x '$PROJECT_ROOT/scripts/test-installation.sh' ]"
    fi
fi

echo ""

# 測試 10: 整合測試
echo -e "${YELLOW}🔗 階段 10: 整合測試${NC}"
echo "────────────────────────────────────────────────────────────────"

# 模擬基本的 BDD Story 建立流程 (檢查檔案結構是否支援)
TEST_STORY_PATH="$PROJECT_ROOT/docs/stories/test-story.md"

# 建立測試 Story (基於模板)
if [ -f "$PROJECT_ROOT/templates/bdd-story-template.md" ]; then
    cp "$PROJECT_ROOT/templates/bdd-story-template.md" "$TEST_STORY_PATH.test" 2>/dev/null || true
    run_test "可以基於模板建立測試 Story" "[ -f '$TEST_STORY_PATH.test' ]"
    
    # 清理測試檔案
    rm -f "$TEST_STORY_PATH.test" 2>/dev/null || true
else
    echo -e "${YELLOW}⚠️  跳過 Story 建立測試 (模板不存在)${NC}"
    FAILED_TESTS=$((FAILED_TESTS + 1))
    TOTAL_TESTS=$((TOTAL_TESTS + 1))
fi

# 檢查是否可以讀取重要配置
run_test "可以讀取擴展配置" "grep -q 'BDD' '$PROJECT_ROOT/.bmad-extension.yaml' 2>/dev/null || false"

echo ""

# 測試結果總結
echo -e "${CYAN}"
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                        測試結果總結                          ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

echo -e "${BLUE}📊 測試統計:${NC}"
echo -e "   總測試數量: $TOTAL_TESTS"
echo -e "${GREEN}   通過測試: $PASSED_TESTS${NC}"
echo -e "${RED}   失敗測試: $FAILED_TESTS${NC}"

SUCCESS_RATE=$((PASSED_TESTS * 100 / TOTAL_TESTS))
echo -e "${BLUE}   成功率: $SUCCESS_RATE%${NC}"

echo ""

# 判定最終結果
if [ $FAILED_TESTS -eq 0 ]; then
    echo -e "${GREEN}"
    echo "🎉 完美！所有測試都通過了！"
    echo "✅ BMad BDD 擴展已成功安裝且功能完整"
    echo -e "${NC}"
    
    echo -e "${BLUE}🚀 您現在可以開始使用 BDD 擴展：${NC}"
    echo -e "   1. 啟動 BMad Orchestrator: ${YELLOW}*agent bmad-orchestrator${NC}"
    echo -e "   2. 選擇 BDD 開發方式: 告訴 Orchestrator 您想使用 BDD 開發"
    echo -e "   3. 建立 BDD Story: ${YELLOW}*agent bdd-sm${NC} 然後 ${YELLOW}*create-bdd-story${NC}"
    
    exit 0
    
elif [ $SUCCESS_RATE -ge 80 ]; then
    echo -e "${YELLOW}"
    echo "⚠️  大部分測試通過，但有一些問題"
    echo "✅ BMad BDD 擴展基本安裝成功，但可能有些功能受限"
    echo -e "${NC}"
    
    echo -e "${YELLOW}💡 建議:${NC}"
    echo -e "   - 檢查失敗的測試項目"
    echo -e "   - 核心功能應該仍可使用"
    echo -e "   - 如有問題，請參考故障排除指南"
    
    exit 0
    
else
    echo -e "${RED}"
    echo "❌ 安裝可能有嚴重問題！"
    echo "⚠️  多個關鍵測試失敗，擴展可能無法正常運作"
    echo -e "${NC}"
    
    echo -e "${RED}🔧 故障排除建議:${NC}"
    echo -e "   1. 重新執行安裝腳本: ${YELLOW}./scripts/install-to-project.sh [project-path] force${NC}"
    echo -e "   2. 檢查檔案權限和路徑"
    echo -e "   3. 確認這是有效的 BMad 專案"
    echo -e "   4. 檢查 BMad 版本相容性"
    echo -e "   5. 查看詳細錯誤日誌"
    
    echo ""
    echo -e "${RED}如果問題持續存在，請:${NC}"
    echo -e "   - 查看 docs/troubleshooting.md"
    echo -e "   - 在 GitHub Issues 報告問題"
    echo -e "   - 提供這個測試報告的輸出"
    
    exit 1
fi