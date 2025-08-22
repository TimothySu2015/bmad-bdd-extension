# BMad 版本適配器

## 適配器目標

確保 BDD 擴展可以在不同版本的 BMad 上穩定運行，提供統一的使用體驗。

## BMad 版本偵測

### 自動版本偵測機制

```yaml
version_detection_methods:
  method_1: "讀取 bmad-core/version.yaml"
  method_2: "分析 bmad-orchestrator.md 結構"
  method_3: "檢查 commands 格式變化"
  method_4: "檢測檔案結構模式"

detection_priority: [method_1, method_2, method_3, method_4]
```

### 版本識別邏輯

```javascript
function detectBMadVersion() {
    // Method 1: 讀取版本檔案
    if (fileExists('bmad-core/version.yaml')) {
        return parseVersionFromFile('bmad-core/version.yaml');
    }
    
    // Method 2: 分析 orchestrator 結構
    const orchestratorContent = readFile('bmad-core/agents/bmad-orchestrator.md');
    if (orchestratorContent.includes('activation-instructions')) {
        if (orchestratorContent.includes('*workflow-guidance')) {
            return 'v4.x';
        }
        return 'v3.x';
    }
    
    // Method 3: 檢查指令格式
    if (orchestratorContent.includes('*agent')) {
        return 'v4.x';
    } else if (orchestratorContent.includes('/agent')) {
        return 'v5.x';
    }
    
    return 'unknown';
}
```

## 版本相容性對應

### BMad v4.x 適配

```yaml
bmad_v4:
  version_range: "4.0.0 - 4.9.9"
  compatibility_status: "fully_compatible"
  
  command_mapping:
    load_agent: "*agent {agent_name}"
    execute_task: "*task {task_name}"  
    start_workflow: "*workflow {workflow_name}"
    get_help: "*help"
    show_status: "*status"
  
  agent_loading:
    method: "direct_file_reference"
    pattern: "bmad-core/agents/{agent_name}.md"
    
  file_structure:
    agents_path: "bmad-core/agents/"
    tasks_path: "bmad-core/tasks/"
    workflows_path: "bmad-core/workflows/"
    
  integration_points:
    orchestrator_commands: ["*agent", "*task", "*workflow"]
    extension_registration: "manual"
    config_file: ".bmad-extension.yaml"
```

### BMad v5.x 適配 (預期)

```yaml
bmad_v5:
  version_range: "5.0.0 - 5.9.9"  
  compatibility_status: "requires_minor_adjustments"
  
  expected_changes:
    command_prefix: "/" instead of "*"
    module_system: "enhanced plugin architecture"
    config_location: "bmad-core/extensions/"
    
  command_mapping:
    load_agent: "/load-agent {extension}:{agent_name}"
    execute_task: "/execute-task {extension}:{task_name}"
    start_workflow: "/start-workflow {extension}:{workflow_name}"
    get_help: "/help {extension}"
    show_status: "/status {extension}"
    
  migration_requirements:
    - "Update command syntax"
    - "Restructure extension registration"
    - "Adapt config file format"
```

### BMad v6.x 適配 (長期規劃)

```yaml
bmad_v6:
  version_range: "6.0.0+"
  compatibility_status: "major_revision_required"
  
  expected_changes:
    plugin_system: "complete overhaul"
    agent_architecture: "containerized agents"
    api_interface: "REST API based"
    
  command_mapping:
    load_agent: "/activate plugin:bdd-extension agent:bdd-sm"
    execute_task: "/run plugin:bdd-extension task:create-bdd-story"
    start_workflow: "/flow plugin:bdd-extension workflow:bdd-development"
    
  migration_strategy: "complete_rewrite_required"
```

## 動態適配實作

### 通用指令介面

```yaml
universal_commands:
  # 使用者看到的統一介面
  load_bdd_agent:
    user_command: "load bdd-sm"
    description: "載入 BDD Scrum Master 代理人"
    
  create_bdd_story:
    user_command: "create bdd story"
    description: "建立 BDD Story"
    
  integrate_workflow:
    user_command: "start bdd workflow"  
    description: "啟動 BDD 開發工作流程"
```

### 適配轉換邏輯

```javascript
class BMadAdapter {
    constructor() {
        this.bmadVersion = this.detectVersion();
        this.commandMap = this.loadCommandMapping();
    }
    
    // 統一指令轉換
    translateCommand(userCommand, parameters = {}) {
        const baseCommand = this.parseUserCommand(userCommand);
        
        switch(this.bmadVersion) {
            case 'v4.x':
                return this.translateToV4(baseCommand, parameters);
            case 'v5.x':
                return this.translateToV5(baseCommand, parameters);
            case 'v6.x':
                return this.translateToV6(baseCommand, parameters);
            default:
                throw new Error(`Unsupported BMad version: ${this.bmadVersion}`);
        }
    }
    
    translateToV4(command, params) {
        const mapping = {
            'load_bdd_agent': `*agent bdd-sm`,
            'create_bdd_story': `*task create-bdd-story`,
            'start_bdd_workflow': `*workflow bdd-development`
        };
        
        return mapping[command] || `*${command}`;
    }
    
    translateToV5(command, params) {
        const mapping = {
            'load_bdd_agent': `/load-agent bdd-extension:bdd-sm`,
            'create_bdd_story': `/execute-task bdd-extension:create-bdd-story`,
            'start_bdd_workflow': `/start-workflow bdd-extension:bdd-development`
        };
        
        return mapping[command] || `/${command}`;
    }
    
    translateToV6(command, params) {
        const mapping = {
            'load_bdd_agent': `/activate plugin:bdd-extension agent:bdd-sm`,
            'create_bdd_story': `/run plugin:bdd-extension task:create-bdd-story`,
            'start_bdd_workflow': `/flow plugin:bdd-extension workflow:bdd-development`
        };
        
        return mapping[command] || `/activate plugin:bdd-extension ${command}`;
    }
}
```

## 自動升級處理

### 升級前檢查

```bash
#!/bin/bash
# pre-upgrade-check.sh

echo "🔍 檢查 BMad 升級相容性..."

# 偵測目前版本
current_version=$(detect_bmad_version)
target_version=$(get_upgrade_target_version)

echo "目前版本: $current_version"
echo "目標版本: $target_version"

# 檢查相容性
compatibility=$(check_compatibility $current_version $target_version)

if [ "$compatibility" = "compatible" ]; then
    echo "✅ BDD 擴展與目標版本相容"
elif [ "$compatibility" = "minor_adjustments" ]; then
    echo "⚠️  需要輕微調整，將自動處理"
    prepare_migration_scripts
else
    echo "❌ 需要手動升級，請參考 migration/ 資料夾"
    exit 1
fi
```

### 升級後自動修復

```bash
#!/bin/bash  
# post-upgrade-fix.sh

echo "🔧 執行升級後自動修復..."

# 偵測新版本
new_version=$(detect_bmad_version)
echo "偵測到 BMad 版本: $new_version"

# 更新適配器配置
update_adapter_config $new_version

# 測試基本功能
test_basic_integration

if [ $? -eq 0 ]; then
    echo "✅ BDD 擴展已成功適配新版本"
else
    echo "❌ 自動修復失敗，需要手動處理"
    generate_error_report
fi
```

## 相容性測試

### 自動化相容性測試

```yaml
compatibility_tests:
  basic_integration:
    - "載入 BDD-SM 代理人"
    - "執行 create-bdd-story 任務"
    - "切換回 BMad Orchestrator"
    
  command_translation:
    - "驗證所有指令正確轉換"
    - "確認參數正確傳遞"
    - "檢查錯誤處理機制"
    
  file_structure:
    - "確認檔案路徑正確"
    - "驗證權限設定"
    - "檢查配置檔案格式"
    
  workflow_integration:
    - "完整 BDD 工作流程測試"
    - "與標準 BMad 流程整合測試"
    - "多版本環境測試"
```

### 測試自動化腳本

```bash
#!/bin/bash
# run-compatibility-tests.sh

echo "🧪 執行相容性測試..."

# 測試基本功能
test_agent_loading
test_task_execution  
test_workflow_integration
test_file_operations

# 生成測試報告
generate_compatibility_report

echo "📊 相容性測試完成，報告位於 logs/compatibility-test-report.html"
```

## 故障排除指南

### 常見相容性問題

#### 問題 1: 指令格式變更
```
問題: "*agent bdd-sm" 無法執行
原因: BMad v5+ 改用 "/" 前綴

解決方案:
1. 檢查 BMad 版本
2. 更新適配器設定  
3. 使用正確的指令格式
```

#### 問題 2: 檔案路徑變更
```
問題: 找不到 bdd-sm.md 檔案
原因: 擴展檔案路徑結構變更

解決方案:
1. 重新偵測檔案結構
2. 更新路徑映射
3. 重新安裝擴展
```

#### 問題 3: 配置格式不相容
```
問題: .bmad-extension.yaml 格式錯誤
原因: 新版本要求不同的配置格式

解決方案:
1. 備份舊配置
2. 轉換為新格式
3. 驗證配置正確性
```

這個適配器確保了 BDD 擴展可以在不同 BMad 版本間平滑運行！