#!/bin/bash

# BMad BDD Extension - Expansion Pack Installation Script
# 將 BDD 擴展安裝為 BMad 擴展包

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
echo "║                   BMad BDD Expansion Pack                    ║"
echo "║                    Installation Script v1.0.0               ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

# 設定路徑
BMAD_METHOD_DIR="$HOME/bmad-method"
EXPANSION_PACKS_DIR="$BMAD_METHOD_DIR/expansion-packs"
BDD_PACK_DIR="$EXPANSION_PACKS_DIR/bmad-bdd-extension"

echo -e "${BLUE}🎯 安裝路徑: $BDD_PACK_DIR${NC}"

# 檢查 BMad Method 是否存在
if [ ! -d "$BMAD_METHOD_DIR" ]; then
    echo -e "${YELLOW}⚠️  BMad Method 目錄不存在，將建立 $BMAD_METHOD_DIR${NC}"
    mkdir -p "$BMAD_METHOD_DIR"
fi

# 建立 expansion-packs 目錄
echo -e "${BLUE}📁 建立擴展包目錄...${NC}"
mkdir -p "$EXPANSION_PACKS_DIR"

# 檢查是否已存在
if [ -d "$BDD_PACK_DIR" ]; then
    echo -e "${YELLOW}⚠️  偵測到已存在的 BDD 擴展包${NC}"
    echo -e "${YELLOW}是否要覆蓋現有安裝? (y/N)${NC}"
    read -r response
    if [[ ! "$response" =~ ^[Yy]$ ]]; then
        echo -e "${BLUE}安裝取消${NC}"
        exit 0
    fi
    
    echo -e "${YELLOW}📦 備份現有安裝...${NC}"
    BACKUP_DIR="$BDD_PACK_DIR-backup-$(date +%Y%m%d-%H%M%S)"
    mv "$BDD_PACK_DIR" "$BACKUP_DIR"
    echo -e "${GREEN}✅ 備份完成: $BACKUP_DIR${NC}"
fi

# 建立 BDD 擴展包目錄
echo -e "${BLUE}🚀 安裝 BDD 擴展包...${NC}"
mkdir -p "$BDD_PACK_DIR"

# 複製所有檔案（除了安裝腳本）
echo -e "${BLUE}📋 複製擴展包檔案...${NC}"
cp -r agents "$BDD_PACK_DIR/"
cp -r tasks "$BDD_PACK_DIR/"
cp -r workflows "$BDD_PACK_DIR/"
cp -r templates "$BDD_PACK_DIR/"
cp -r adapters "$BDD_PACK_DIR/"
cp -r docs "$BDD_PACK_DIR/"
cp config.yaml "$BDD_PACK_DIR/"
cp .bmad-extension.yaml "$BDD_PACK_DIR/"
cp package.json "$BDD_PACK_DIR/"
cp CHANGELOG.md "$BDD_PACK_DIR/"
cp LICENSE "$BDD_PACK_DIR/"

echo -e "${GREEN}✅ BDD 擴展包安裝完成${NC}"

# 驗證安裝
echo -e "${BLUE}🔍 驗證安裝...${NC}"

REQUIRED_FILES=(
    "$BDD_PACK_DIR/agents/bdd-sm.md"
    "$BDD_PACK_DIR/tasks/create-bdd-story.md"
    "$BDD_PACK_DIR/config.yaml"
)

VERIFICATION_PASSED=true
for file in "${REQUIRED_FILES[@]}"; do
    if [ ! -f "$file" ]; then
        echo -e "${RED}❌ 檔案驗證失敗: $(basename "$file")${NC}"
        VERIFICATION_PASSED=false
    else
        echo -e "${GREEN}✅ $(basename "$file")${NC}"
    fi
done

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
    echo -e "${GREEN}🎉 BMad BDD 擴展包安裝完成！${NC}"
    echo ""
    echo -e "${BLUE}📋 使用方式:${NC}"
    echo -e "${YELLOW}1. 在任何 BMad 專案中執行:${NC}"
    echo -e "   *agent bdd-sm"
    echo ""
    echo -e "${YELLOW}2. 或透過 BMad Orchestrator:${NC}"
    echo -e "   *agent bmad-orchestrator"
    echo -e "   \"我想要用 BDD 方式開發功能\""
    echo ""
    echo -e "${YELLOW}3. 直接執行 BDD 任務:${NC}"
    echo -e "   *task create-bdd-story"
    echo ""
    echo -e "${BLUE}📚 更多資訊:${NC}"
    echo -e "   - 擴展包位置: $BDD_PACK_DIR"
    echo -e "   - 文件: $BDD_PACK_DIR/docs/quick-start.md"
    
    exit 0
else
    echo -e "${RED}❌ 安裝過程中發生錯誤${NC}"
    exit 1
fi