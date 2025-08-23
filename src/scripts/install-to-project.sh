#!/bin/bash

# BMad BDD Extension 安裝腳本
# 將 BDD 擴展安裝到目標 BMad 專案中

set -e

# 顏色定義
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 顯示標題
echo -e "${BLUE}"
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                    BMad BDD Extension                        ║"
echo "║                      安裝腳本 v1.1.0                         ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

# 參數處理
TARGET_PROJECT=$1
FORCE_INSTALL=${2:-false}

if [ -z "$TARGET_PROJECT" ]; then
    echo -e "${YELLOW}使用方式: $0 <target-project-path> [force]${NC}"
    echo -e "${YELLOW}範例: $0 /path/to/my-bmad-project${NC}"
    echo -e "${YELLOW}強制安裝: $0 /path/to/my-bmad-project force${NC}"
    exit 1
fi

# 檢查目標專案是否存在
if [ ! -d "$TARGET_PROJECT" ]; then
    echo -e "${RED}❌ 目標專案資料夾不存在: $TARGET_PROJECT${NC}"
    exit 1
fi

echo -e "${BLUE}🎯 目標專案: $TARGET_PROJECT${NC}"

# 檢查是否為有效的 BMad 專案
echo -e "${BLUE}🔍 檢查 BMad 專案結構...${NC}"

BMAD_CORE_PATH="$TARGET_PROJECT/.bmad-core"
if [ ! -d "$BMAD_CORE_PATH" ]; then
    echo -e "${RED}❌ 這不是一個有效的 BMad 專案 (缺少 .bmad-core 資料夾)${NC}"
    exit 1
fi

# 檢查必要的 BMad 核心檔案
if [ ! -f "$BMAD_CORE_PATH/agents/bmad-orchestrator.md" ] && [ ! -f "$BMAD_CORE_PATH/agents/bmad-master.md" ]; then
    echo -e "${RED}❌ BMad 核心檔案不完整 (缺少 bmad-orchestrator.md 或 bmad-master.md)${NC}"
    exit 1
fi

echo -e "${GREEN}✅ BMad 專案結構驗證通過${NC}"

# 偵測 BMad 版本
echo -e "${BLUE}🔍 偵測 BMad 版本...${NC}"

BMAD_VERSION="unknown"
if [ -f "$BMAD_CORE_PATH/version.yaml" ]; then
    BMAD_VERSION=$(grep "version:" "$BMAD_CORE_PATH/version.yaml" | cut -d'"' -f2)
elif [ -f "$BMAD_CORE_PATH/core-config.yaml" ]; then
    BMAD_VERSION="6.x"
elif grep -q "workflow-guidance" "$BMAD_CORE_PATH/agents/bmad-orchestrator.md" 2>/dev/null; then
    BMAD_VERSION="4.x-5.x"
else
    BMAD_VERSION="3.x-or-older"
fi

echo -e "${GREEN}📋 偵測到 BMad 版本: $BMAD_VERSION${NC}"

# 檢查版本相容性
echo -e "${BLUE}🔄 檢查版本相容性...${NC}"

COMPATIBLE=true
case $BMAD_VERSION in
    "6."*|"6.x")
        echo -e "${GREEN}✅ BMad v6.x 完全相容 (最新版本)${NC}"
        ;;
    "4."*|"4.x-5.x")
        echo -e "${GREEN}✅ BMad v4.x-5.x 完全相容${NC}"
        ;;
    "3."*|"3.x-or-older")
        echo -e "${RED}❌ BMad v3.x 不受支援，請升級到 v4.x 或更高版本${NC}"
        COMPATIBLE=false
        ;;
    *)
        echo -e "${YELLOW}⚠️  未知版本，將嘗試相容性安裝${NC}"
        ;;
esac

if [ "$COMPATIBLE" = false ] && [ "$FORCE_INSTALL" != "force" ]; then
    echo -e "${RED}安裝中止。使用 'force' 參數強制安裝。${NC}"
    exit 1
fi

# 檢查是否已安裝 BDD 擴展
echo -e "${BLUE}🔍 檢查現有安裝...${NC}"

ALREADY_INSTALLED=false
if [ -f "$TARGET_PROJECT/.bmad-extension.yaml" ]; then
    if grep -q "BDD Story-Driven Development" "$TARGET_PROJECT/.bmad-extension.yaml"; then
        ALREADY_INSTALLED=true
        echo -e "${YELLOW}⚠️  偵測到已安裝的 BDD 擴展${NC}"
    fi
fi

# 處理已存在的安裝
if [ "$ALREADY_INSTALLED" = true ]; then
    if [ "$FORCE_INSTALL" != "force" ]; then
        echo -e "${YELLOW}是否要覆蓋現有安裝? (y/N)${NC}"
        read -r response
        if [[ ! "$response" =~ ^[Yy]$ ]]; then
            echo -e "${BLUE}安裝取消${NC}"
            exit 0
        fi
    fi
    
    echo -e "${YELLOW}📦 備份現有安裝...${NC}"
    BACKUP_DIR="$TARGET_PROJECT/.bmad-extension-backup-$(date +%Y%m%d-%H%M%S)"
    mkdir -p "$BACKUP_DIR"
    
    # 備份可能存在的 BDD 檔案
    [ -f "$BMAD_CORE_PATH/agents/bdd-sm.md" ] && cp "$BMAD_CORE_PATH/agents/bdd-sm.md" "$BACKUP_DIR/"
    [ -f "$TARGET_PROJECT/.bmad-extension.yaml" ] && cp "$TARGET_PROJECT/.bmad-extension.yaml" "$BACKUP_DIR/"
    
    echo -e "${GREEN}✅ 備份完成: $BACKUP_DIR${NC}"
fi

# 開始安裝
echo -e "${BLUE}🚀 開始安裝 BDD 擴展...${NC}"

# 取得腳本目錄和源碼目錄
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$(dirname "$SCRIPT_DIR")"

# 安裝步驟 1: 複製代理人檔案
echo -e "${BLUE}📁 安裝代理人檔案...${NC}"
mkdir -p "$BMAD_CORE_PATH/agents"
cp "$SOURCE_DIR/agents/bdd-sm.md" "$BMAD_CORE_PATH/agents/"
echo -e "${GREEN}✅ BDD Scrum Master 代理人已安裝${NC}"

# 安裝步驟 2: 複製任務檔案
echo -e "${BLUE}📋 安裝任務檔案...${NC}"
mkdir -p "$BMAD_CORE_PATH/tasks"
cp "$SOURCE_DIR/tasks/create-bdd-story.md" "$BMAD_CORE_PATH/tasks/"
cp "$SOURCE_DIR/tasks/bdd-integration.md" "$BMAD_CORE_PATH/tasks/"
[ -f "$SOURCE_DIR/tasks/analyze-coverage.md" ] && cp "$SOURCE_DIR/tasks/analyze-coverage.md" "$BMAD_CORE_PATH/tasks/"
[ -f "$SOURCE_DIR/tasks/sync-bdd-from-dt.md" ] && cp "$SOURCE_DIR/tasks/sync-bdd-from-dt.md" "$BMAD_CORE_PATH/tasks/"
[ -f "$SOURCE_DIR/tasks/validate-next-story.md" ] && cp "$SOURCE_DIR/tasks/validate-next-story.md" "$BMAD_CORE_PATH/tasks/"
[ -f "$SOURCE_DIR/tasks/validate-story-consistency.md" ] && cp "$SOURCE_DIR/tasks/validate-story-consistency.md" "$BMAD_CORE_PATH/tasks/"
echo -e "${GREEN}✅ BDD 任務檔案已安裝${NC}"

# 安裝步驟 3: 複製工作流程檔案
echo -e "${BLUE}🔄 安裝工作流程檔案...${NC}"
mkdir -p "$BMAD_CORE_PATH/workflows"
cp "$SOURCE_DIR/workflows/bdd-development.md" "$BMAD_CORE_PATH/workflows/"
echo -e "${GREEN}✅ BDD 工作流程已安裝${NC}"

# 安裝步驟 4: 複製模板檔案
echo -e "${BLUE}📄 安裝模板檔案...${NC}"
mkdir -p "$BMAD_CORE_PATH/templates"
cp "$SOURCE_DIR/templates/bdd-story-template.md" "$BMAD_CORE_PATH/templates/"
[ -f "$SOURCE_DIR/templates/decision-table-template.md" ] && cp "$SOURCE_DIR/templates/decision-table-template.md" "$BMAD_CORE_PATH/templates/"
echo -e "${GREEN}✅ BDD 模板檔案已安裝${NC}"

# 安裝步驟 5: 複製適配器檔案
echo -e "${BLUE}🔧 安裝適配器檔案...${NC}"
mkdir -p "$BMAD_CORE_PATH/adapters"
cp "$SOURCE_DIR/adapters/bmad-adapter.md" "$BMAD_CORE_PATH/adapters/"
echo -e "${GREEN}✅ 版本適配器已安裝${NC}"

# 安裝步驟 6: 安裝擴展配置
echo -e "${BLUE}⚙️ 配置擴展設定...${NC}"
cp "$SOURCE_DIR/.bmad-extension.yaml" "$TARGET_PROJECT/"
cp "$SOURCE_DIR/config.yaml" "$TARGET_PROJECT/"

# 根據偵測到的 BMad 版本調整配置
if [ "$BMAD_VERSION" != "unknown" ]; then
    sed -i.bak "s/tested_versions: \[.*\]/tested_versions: [\"$BMAD_VERSION\"]/" "$TARGET_PROJECT/.bmad-extension.yaml"
    rm -f "$TARGET_PROJECT/.bmad-extension.yaml.bak" 2>/dev/null || true
fi

echo -e "${GREEN}✅ 擴展配置已安裝${NC}"

# 安裝 Claude Code 整合檔案
echo -e "${BLUE}⚡ 安裝 Claude Code 整合檔案...${NC}"

# 安裝到 .claude/commands/BMad/agents/ (直接代理人載入)
CLAUDE_AGENTS_PATH="$TARGET_PROJECT/.claude/commands/BMad/agents"
mkdir -p "$CLAUDE_AGENTS_PATH"
cp "$SOURCE_DIR/agents/bdd-sm.md" "$CLAUDE_AGENTS_PATH/"
echo -e "${GREEN}✅ 代理人已安裝到 .claude 目錄${NC}"

# 檢查 Claude Code 安裝
CLAUDE_CODE_INSTALLED=false
CLAUDE_COMMANDS_PATH=""

# 檢查常見的 Claude Code 安裝路徑
POSSIBLE_CLAUDE_PATHS=(
    "$HOME/.claude/commands/BMad/agents"
    "$HOME/.config/claude/commands/BMad/agents"
)

for path in "${POSSIBLE_CLAUDE_PATHS[@]}"; do
    if [ -d "$path" ]; then
        CLAUDE_CODE_INSTALLED=true
        CLAUDE_COMMANDS_PATH="$path"
        echo -e "${GREEN}✅ 找到 Claude Code 命令路徑: $path${NC}"
        break
    fi
done

if [ "$CLAUDE_CODE_INSTALLED" = false ]; then
    echo -e "${YELLOW}ℹ️  未檢測到 Claude Code，但 .claude 代理人檔案已安裝${NC}"
else
    # 安裝 Claude Code 斜線命令
    echo -e "${BLUE}⚡ 安裝 Claude Code 斜線命令...${NC}"
    SOURCE_CLAUDE_COMMAND="$SOURCE_DIR/claude-commands/bdd-sm.md"
    
    if [ -f "$SOURCE_CLAUDE_COMMAND" ]; then
        cp "$SOURCE_CLAUDE_COMMAND" "$CLAUDE_COMMANDS_PATH/"
        echo -e "${GREEN}✅ Claude Code 斜線命令已安裝${NC}"
        echo -e "${GREEN}   重啟後 /BMad\\agents:bdd-sm 將可用${NC}"
    else
        echo -e "${YELLOW}⚠️  Claude Code 命令檔案未找到: $SOURCE_CLAUDE_COMMAND${NC}"
    fi
fi

# 安裝步驟 7: 建立必要資料夾
echo -e "${BLUE}📁 建立專案結構...${NC}"
mkdir -p "$TARGET_PROJECT/docs/stories"
mkdir -p "$TARGET_PROJECT/scripts"

# 複製實用腳本
if [ -d "scripts" ]; then
    cp scripts/test-installation.sh "$TARGET_PROJECT/scripts/" 2>/dev/null || true
    cp scripts/validate-config.js "$TARGET_PROJECT/scripts/" 2>/dev/null || true
    chmod +x "$TARGET_PROJECT/scripts/"*.sh 2>/dev/null || true
fi

echo -e "${GREEN}✅ 專案結構已建立${NC}"

# 安裝步驟 8: 安裝 Copilot chatmode 檔案
echo -e "${BLUE}💬 安裝 Copilot chatmode 檔案...${NC}"
CHATMODES_PATH="$TARGET_PROJECT/.github/chatmodes"
mkdir -p "$CHATMODES_PATH"
SOURCE_CHATMODE="$SOURCE_DIR/chatmodes/bdd-sm.chatmode.md"

if [ -f "$SOURCE_CHATMODE" ]; then
    cp "$SOURCE_CHATMODE" "$CHATMODES_PATH/"
    echo -e "${GREEN}✅ Copilot chatmode 已安裝${NC}"
    echo -e "${GREEN}   BDD Scrum Master chatmode 可在 GitHub Copilot 中使用${NC}"
else
    echo -e "${YELLOW}⚠️  Chatmode 檔案未找到: $SOURCE_CHATMODE${NC}"
fi

# 驗證安裝
echo -e "${BLUE}🔍 驗證安裝...${NC}"

VERIFICATION_PASSED=true

# 檢查關鍵檔案是否存在
REQUIRED_FILES=(
    "$BMAD_CORE_PATH/agents/bdd-sm.md"
    "$TARGET_PROJECT/.claude/commands/BMad/agents/bdd-sm.md"
    "$BMAD_CORE_PATH/tasks/create-bdd-story.md"
    "$BMAD_CORE_PATH/tasks/bdd-integration.md"
    "$BMAD_CORE_PATH/tasks/sync-bdd-from-dt.md"
    "$BMAD_CORE_PATH/tasks/analyze-coverage.md"
    "$BMAD_CORE_PATH/tasks/validate-next-story.md"
    "$BMAD_CORE_PATH/tasks/validate-story-consistency.md"
    "$BMAD_CORE_PATH/workflows/bdd-development.md"
    "$BMAD_CORE_PATH/templates/bdd-story-template.md"
    "$BMAD_CORE_PATH/templates/decision-table-template.md"
    "$TARGET_PROJECT/.bmad-extension.yaml"
)

for file in "${REQUIRED_FILES[@]}"; do
    if [ ! -f "$file" ]; then
        echo -e "${RED}❌ 檔案驗證失敗: $file${NC}"
        VERIFICATION_PASSED=false
    else
        echo -e "${GREEN}✅ $(basename "$file")${NC}"
    fi
done

# 檢查檔案內容完整性
if ! grep -q "bdd-sm" "$BMAD_CORE_PATH/agents/bdd-sm.md"; then
    echo -e "${RED}❌ BDD-SM 代理人檔案內容不完整${NC}"
    VERIFICATION_PASSED=false
fi

if ! grep -q "create-bdd-story" "$BMAD_CORE_PATH/tasks/create-bdd-story.md"; then
    echo -e "${RED}❌ BDD Story 建立任務檔案內容不完整${NC}"
    VERIFICATION_PASSED=false
fi

# 最終結果
echo -e "${BLUE}"
echo "╔══════════════════════════════════════════════════════════════╗"
if [ "$VERIFICATION_PASSED" = true ]; then
    echo -e "║                    ${GREEN}安裝成功！${BLUE}                          ║"
else
    echo -e "║                    ${RED}安裝失敗！${BLUE}                          ║"
fi
echo "╚══════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

if [ "$VERIFICATION_PASSED" = true ]; then
    echo -e "${GREEN}🎉 BMad BDD 擴展安裝完成！${NC}"
    echo ""
    echo -e "${BLUE}📋 快速開始指南:${NC}"
    echo -e "${YELLOW}1. 進入您的專案資料夾${NC}"
    echo -e "   cd $TARGET_PROJECT"
    echo ""
    echo -e "${YELLOW}2. 啟動 BMad Orchestrator${NC}"
    echo -e "   *agent bmad-orchestrator"
    echo ""
    echo -e "${YELLOW}3. 選擇 BDD 開發方式${NC}"
    echo -e "   告訴 Orchestrator: \"我想要用 BDD 方式開發功能\""
    echo ""
    echo -e "${YELLOW}4. 開始建立 BDD Story${NC}"
    echo -e "   *agent bdd-sm"
    echo -e "   *create-bdd-story"
    echo ""
    echo -e "${BLUE}📚 更多資訊請參考:${NC}"
    echo -e "   - README.md: 完整使用指南"
    echo -e "   - docs/user-guide.md: 詳細使用說明"
    echo -e "   - 測試安裝: ./scripts/test-installation.sh"
    
    if [ "$ALREADY_INSTALLED" = true ]; then
        echo ""
        echo -e "${BLUE}💾 備份資訊:${NC}"
        echo -e "   舊版本已備份到: $BACKUP_DIR"
    fi
    
    exit 0
else
    echo -e "${RED}❌ 安裝過程中發生錯誤，請檢查上述錯誤訊息${NC}"
    echo -e "${YELLOW}💡 故障排除建議:${NC}"
    echo -e "   1. 確認目標專案是有效的 BMad 專案"
    echo -e "   2. 檢查檔案權限"
    echo -e "   3. 嘗試使用 'force' 參數強制安裝"
    echo -e "   4. 查看安裝日誌獲取更多資訊"
    
    exit 1
fi