# BMad BDD Extension Windows Installation Script
# PowerShell Version
param(
    [Parameter(Mandatory=$true)]
    [string]$TargetProject,
    
    [switch]$Force
)

# Display Header
Write-Host ""
Write-Host "================================================================" -ForegroundColor Blue
Write-Host "                    BMad BDD Extension                         " -ForegroundColor Blue
Write-Host "                   Windows Installation v1.1.0                " -ForegroundColor Blue
Write-Host "================================================================" -ForegroundColor Blue
Write-Host ""

# Check if target project exists
if (-Not (Test-Path $TargetProject)) {
    Write-Host "Error: Target project folder does not exist: $TargetProject" -ForegroundColor Red
    exit 1
}

Write-Host "Target Project: $TargetProject" -ForegroundColor Blue

# Check if it's a valid BMad project
Write-Host "Checking BMad project structure..." -ForegroundColor Blue

$BmadCorePath = Join-Path $TargetProject ".bmad-core"
if (-Not (Test-Path $BmadCorePath)) {
    Write-Host "Error: Not a valid BMad project (missing .bmad-core folder)" -ForegroundColor Red
    exit 1
}

# Check for required BMad core files
$OrchestratorPath = Join-Path $BmadCorePath "agents\bmad-orchestrator.md"
$MasterPath = Join-Path $BmadCorePath "agents\bmad-master.md"
if (-Not (Test-Path $OrchestratorPath) -and -Not (Test-Path $MasterPath)) {
    Write-Host "Error: BMad core files incomplete (missing bmad-orchestrator.md or bmad-master.md)" -ForegroundColor Red
    exit 1
}

Write-Host "SUCCESS: BMad project structure validation passed" -ForegroundColor Green

# Detect BMad version
Write-Host "Detecting BMad version..." -ForegroundColor Blue

$BmadVersion = "unknown"
$VersionPath = Join-Path $BmadCorePath "version.yaml"
$CoreConfigPath = Join-Path $BmadCorePath "core-config.yaml"
if (Test-Path $VersionPath) {
    $content = Get-Content $VersionPath
    $versionLine = $content | Where-Object { $_ -match "version:" }
    if ($versionLine) {
        $BmadVersion = ($versionLine -split '"')[1]
    }
} elseif (Test-Path $CoreConfigPath) {
    $BmadVersion = "6.x"
} elseif ((Test-Path $OrchestratorPath) -and ((Get-Content $OrchestratorPath -ErrorAction SilentlyContinue) -match "workflow-guidance")) {
    $BmadVersion = "4.x-5.x"
} else {
    $BmadVersion = "3.x-or-older"
}

Write-Host "Detected BMad version: $BmadVersion" -ForegroundColor Green

# Check version compatibility
Write-Host "Checking version compatibility..." -ForegroundColor Blue

$Compatible = $true
switch -Wildcard ($BmadVersion) {
    "6.*" { 
        Write-Host "SUCCESS: BMad v6.x fully compatible (latest version)" -ForegroundColor Green
    }
    "4.*" { 
        Write-Host "SUCCESS: BMad v4.x-5.x fully compatible" -ForegroundColor Green
    }
    "3.*" { 
        Write-Host "ERROR: BMad v3.x not supported, please upgrade to v4.x or higher" -ForegroundColor Red
        $Compatible = $false
    }
    default { 
        Write-Host "WARNING: Unknown version, attempting compatibility installation" -ForegroundColor Yellow
    }
}

if (-Not $Compatible -and -Not $Force) {
    Write-Host "Installation aborted. Use -Force parameter to force installation." -ForegroundColor Red
    exit 1
}

# Check existing installation
Write-Host "Checking for existing installation..." -ForegroundColor Blue

$ExtensionConfigPath = Join-Path $TargetProject ".bmad-extension.yaml"
$AlreadyInstalled = $false
if (Test-Path $ExtensionConfigPath) {
    $content = Get-Content $ExtensionConfigPath
    if ($content -match "BDD Story-Driven Development") {
        $AlreadyInstalled = $true
        Write-Host "WARNING: Detected existing BDD extension installation" -ForegroundColor Yellow
    }
}

# Handle existing installation
if ($AlreadyInstalled) {
    if (-Not $Force) {
        $response = Read-Host "Do you want to overwrite the existing installation? (y/N)"
        if ($response -notmatch "^[Yy]$") {
            Write-Host "Installation cancelled" -ForegroundColor Blue
            exit 0
        }
    }
    
    Write-Host "Backing up existing installation..." -ForegroundColor Yellow
    $BackupDir = Join-Path $TargetProject (".bmad-extension-backup-" + (Get-Date -Format "yyyyMMdd-HHmmss"))
    New-Item -ItemType Directory -Path $BackupDir -Force | Out-Null
    
    # Backup existing BDD files
    $BddSmPath = Join-Path $BmadCorePath "agents\bdd-sm.md"
    if (Test-Path $BddSmPath) {
        Copy-Item $BddSmPath $BackupDir
    }
    if (Test-Path $ExtensionConfigPath) {
        Copy-Item $ExtensionConfigPath $BackupDir
    }
    
    Write-Host "SUCCESS: Backup completed: $BackupDir" -ForegroundColor Green
}

# Check if Claude Code is installed
Write-Host "Checking for Claude Code installation..." -ForegroundColor Blue

$ClaudeCodeInstalled = $false
$ClaudeCommandsPath = $null

# Check common Claude Code installation paths
$PossibleClaudePaths = @(
    (Join-Path $TargetProject ".claude\commands\BMad\agents"),
    (Join-Path $env:USERPROFILE ".claude\commands\BMad\agents"),
    (Join-Path $env:APPDATA "Claude\commands\BMad\agents")
)

foreach ($path in $PossibleClaudePaths) {
    if (Test-Path $path) {
        $ClaudeCodeInstalled = $true
        $ClaudeCommandsPath = $path
        Write-Host "SUCCESS: Found Claude Code commands at: $path" -ForegroundColor Green
        break
    }
}

if (-Not $ClaudeCodeInstalled) {
    Write-Host "INFO: Claude Code not detected. Skipping Claude Code slash command installation." -ForegroundColor Yellow
    Write-Host "      BDD extension will still work with *agent bdd-sm commands." -ForegroundColor Yellow
}

# Start installation
Write-Host "Starting BDD extension installation..." -ForegroundColor Blue

try {
    # Get the script directory and source directory
    $ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
    $SourceDir = Split-Path -Parent $ScriptDir

    # Step 1: Copy agent files
    Write-Host "Installing agent files..." -ForegroundColor Blue
    $AgentsPath = Join-Path $BmadCorePath "agents"
    New-Item -ItemType Directory -Path $AgentsPath -Force | Out-Null
    $SourceAgentFile = Join-Path $SourceDir "agents\bdd-sm.md"
    Copy-Item $SourceAgentFile $AgentsPath -Force
    Write-Host "SUCCESS: BDD Scrum Master agent installed" -ForegroundColor Green

    # Step 2: Copy task files
    Write-Host "Installing task files..." -ForegroundColor Blue
    $TasksPath = Join-Path $BmadCorePath "tasks"
    New-Item -ItemType Directory -Path $TasksPath -Force | Out-Null
    
    # Copy all task files
    $TaskFiles = @(
        "create-bdd-story.md",
        "bdd-integration.md", 
        "sync-bdd-from-dt.md",
        "analyze-coverage.md",
        "validate-next-story.md",
        "validate-story-consistency.md"
    )
    
    foreach ($taskFile in $TaskFiles) {
        $SourceTask = Join-Path $SourceDir "tasks\$taskFile"
        if (Test-Path $SourceTask) {
            Copy-Item $SourceTask $TasksPath -Force
            Write-Host "SUCCESS: $taskFile copied" -ForegroundColor Green
        } else {
            Write-Host "WARNING: $taskFile not found at $SourceTask" -ForegroundColor Yellow
        }
    }
    
    Write-Host "SUCCESS: BDD task files installation completed" -ForegroundColor Green

    # Step 3: Copy workflow files
    Write-Host "Installing workflow files..." -ForegroundColor Blue
    $WorkflowsPath = Join-Path $BmadCorePath "workflows"
    New-Item -ItemType Directory -Path $WorkflowsPath -Force | Out-Null
    $SourceWorkflow = Join-Path $SourceDir "workflows\bdd-development.md"
    Copy-Item $SourceWorkflow $WorkflowsPath -Force
    Write-Host "SUCCESS: BDD workflow files installed" -ForegroundColor Green

    # Step 4: Copy template files
    Write-Host "Installing template files..." -ForegroundColor Blue
    $TemplatesPath = Join-Path $BmadCorePath "templates"
    New-Item -ItemType Directory -Path $TemplatesPath -Force | Out-Null
    
    # Debug: Show paths being used
    Write-Host "Source directory: $SourceDir" -ForegroundColor Cyan
    Write-Host "Target templates path: $TemplatesPath" -ForegroundColor Cyan
    
    $SourceTemplate1 = Join-Path $SourceDir "templates\bdd-story-template.md"
    $SourceTemplate2 = Join-Path $SourceDir "templates\decision-table-template.md"
    
    Write-Host "Copying template 1: $SourceTemplate1" -ForegroundColor Cyan
    if (Test-Path $SourceTemplate1) {
        Copy-Item $SourceTemplate1 $TemplatesPath -Force
        Write-Host "SUCCESS: bdd-story-template.md copied" -ForegroundColor Green
    } else {
        Write-Host "WARNING: bdd-story-template.md not found at $SourceTemplate1" -ForegroundColor Yellow
    }
    
    Write-Host "Copying template 2: $SourceTemplate2" -ForegroundColor Cyan
    if (Test-Path $SourceTemplate2) {
        Copy-Item $SourceTemplate2 $TemplatesPath -Force
        Write-Host "SUCCESS: decision-table-template.md copied" -ForegroundColor Green
    } else {
        Write-Host "WARNING: decision-table-template.md not found at $SourceTemplate2" -ForegroundColor Yellow
    }
    
    Write-Host "SUCCESS: Template files installation completed" -ForegroundColor Green

    # Step 5: Copy adapter files
    Write-Host "Installing adapter files..." -ForegroundColor Blue
    $AdaptersPath = Join-Path $BmadCorePath "adapters"
    New-Item -ItemType Directory -Path $AdaptersPath -Force | Out-Null
    $SourceAdapter = Join-Path $SourceDir "adapters\bmad-adapter.md"
    Copy-Item $SourceAdapter $AdaptersPath -Force
    Write-Host "SUCCESS: Version adapter installed" -ForegroundColor Green

    # Step 6: Install extension configuration
    Write-Host "Configuring extension settings..." -ForegroundColor Blue
    $SourceConfig = Join-Path $SourceDir ".bmad-extension.yaml"
    $SourceConfigYaml = Join-Path $SourceDir "config.yaml"
    Copy-Item $SourceConfig $TargetProject -Force
    Copy-Item $SourceConfigYaml $TargetProject -Force

    # Adjust configuration based on detected BMad version
    if ($BmadVersion -ne "unknown") {
        $ConfigContent = Get-Content $ExtensionConfigPath
        $ConfigContent = $ConfigContent -replace 'tested_versions: \[.*\]', "tested_versions: [`"$BmadVersion`"]"
        $ConfigContent | Set-Content $ExtensionConfigPath
    }

    Write-Host "SUCCESS: Extension configuration installed" -ForegroundColor Green

    # Step 7: Create necessary folders
    Write-Host "Creating project structure..." -ForegroundColor Blue
    $StoriesPath = Join-Path $TargetProject "docs\stories"
    $ScriptsPath = Join-Path $TargetProject "scripts"
    New-Item -ItemType Directory -Path $StoriesPath -Force | Out-Null
    New-Item -ItemType Directory -Path $ScriptsPath -Force | Out-Null

    # Copy utility scripts
    if (Test-Path "scripts") {
        if (Test-Path "scripts\test-installation.sh") {
            Copy-Item "scripts\test-installation.sh" $ScriptsPath -Force
        }
        if (Test-Path "scripts\validate-config.js") {
            Copy-Item "scripts\validate-config.js" $ScriptsPath -Force
        }
    }

    Write-Host "SUCCESS: Project structure created" -ForegroundColor Green

    # Step 8: Install Claude Code integration files
    Write-Host "Installing Claude Code integration files..." -ForegroundColor Blue
    
    # Install to .claude/commands/BMad/agents/ (direct agent loading)
    $ClaudeAgentsPath = Join-Path $TargetProject ".claude\commands\BMad\agents"
    New-Item -ItemType Directory -Path $ClaudeAgentsPath -Force | Out-Null
    Copy-Item $SourceAgentFile $ClaudeAgentsPath -Force
    Write-Host "SUCCESS: Agent installed to .claude directory" -ForegroundColor Green
    
    # Install Claude Code slash command (if Claude Code is detected)
    if ($ClaudeCodeInstalled) {
        $SourceClaudeCommand = Join-Path $SourceDir "claude-commands\bdd-sm.md"
        
        if (Test-Path $SourceClaudeCommand) {
            Copy-Item $SourceClaudeCommand $ClaudeCommandsPath -Force
            Write-Host "SUCCESS: Claude Code slash command installed" -ForegroundColor Green
            Write-Host "         After restart, /BMad\agents:bdd-sm will be available" -ForegroundColor Green
        } else {
            Write-Host "WARNING: Claude Code command file not found: $SourceClaudeCommand" -ForegroundColor Yellow
        }
    } else {
        Write-Host "INFO: Claude Code not detected, but .claude agent files installed" -ForegroundColor Yellow
    }

    # Step 9: Install Copilot chatmode file
    Write-Host "Installing Copilot chatmode file..." -ForegroundColor Blue
    $ChatmodesPath = Join-Path $TargetProject ".github\chatmodes"
    New-Item -ItemType Directory -Path $ChatmodesPath -Force | Out-Null
    $SourceChatmode = Join-Path $SourceDir "chatmodes\bdd-sm.chatmode.md"
    
    if (Test-Path $SourceChatmode) {
        Copy-Item $SourceChatmode $ChatmodesPath -Force
        Write-Host "SUCCESS: Copilot chatmode installed" -ForegroundColor Green
        Write-Host "         BDD Scrum Master chatmode available in GitHub Copilot" -ForegroundColor Green
    } else {
        Write-Host "WARNING: Chatmode file not found: $SourceChatmode" -ForegroundColor Yellow
    }

    # Verify installation
    Write-Host "Verifying installation..." -ForegroundColor Blue

    $VerificationPassed = $true
    $RequiredFiles = @(
        (Join-Path $BmadCorePath "agents\bdd-sm.md"),
        (Join-Path $TargetProject ".claude\commands\BMad\agents\bdd-sm.md"),
        (Join-Path $BmadCorePath "tasks\create-bdd-story.md"),
        (Join-Path $BmadCorePath "tasks\bdd-integration.md"),
        (Join-Path $BmadCorePath "tasks\sync-bdd-from-dt.md"),
        (Join-Path $BmadCorePath "tasks\analyze-coverage.md"),
        (Join-Path $BmadCorePath "tasks\validate-next-story.md"),
        (Join-Path $BmadCorePath "tasks\validate-story-consistency.md"),
        (Join-Path $BmadCorePath "workflows\bdd-development.md"),
        (Join-Path $TargetProject ".bmad-extension.yaml"),
        (Join-Path $BmadCorePath "templates\bdd-story-template.md"),
        (Join-Path $BmadCorePath "templates\decision-table-template.md")
    )

    foreach ($file in $RequiredFiles) {
        if (-Not (Test-Path $file)) {
            Write-Host "ERROR: File verification failed: $file" -ForegroundColor Red
            $VerificationPassed = $false
        } else {
            Write-Host "SUCCESS: $(Split-Path $file -Leaf)" -ForegroundColor Green
        }
    }

    # Check file content integrity
    $BddSmPath = Join-Path $BmadCorePath "agents\bdd-sm.md"
    if (Test-Path $BddSmPath) {
        $content = Get-Content $BddSmPath
        if (-Not ($content -match "bdd-sm")) {
            Write-Host "ERROR: BDD-SM agent file content incomplete" -ForegroundColor Red
            $VerificationPassed = $false
        }
    }

    # Final result
    Write-Host ""
    Write-Host "================================================================" -ForegroundColor Blue
    if ($VerificationPassed) {
        Write-Host "                    INSTALLATION SUCCESS!                      " -ForegroundColor Green
    } else {
        Write-Host "                    INSTALLATION FAILED!                       " -ForegroundColor Red
    }
    Write-Host "================================================================" -ForegroundColor Blue
    Write-Host ""

    if ($VerificationPassed) {
        Write-Host "BMad BDD Extension installation completed successfully!" -ForegroundColor Green
        Write-Host ""
        Write-Host "Quick Start Guide:" -ForegroundColor Blue
        Write-Host "1. Navigate to your project folder" -ForegroundColor Yellow
        Write-Host "   cd `"$TargetProject`""
        Write-Host ""
        Write-Host "2. Start BMad Orchestrator" -ForegroundColor Yellow
        Write-Host "   *agent bmad-orchestrator"
        Write-Host ""
        Write-Host "3. Choose BDD development approach" -ForegroundColor Yellow
        Write-Host "   Tell Orchestrator: 'I want to use BDD approach for development'"
        Write-Host ""
        Write-Host "4. Start creating BDD Story" -ForegroundColor Yellow
        Write-Host "   *agent bdd-sm"
        Write-Host "   *create-bdd-story"
        Write-Host ""
        Write-Host "For more information, please refer to:" -ForegroundColor Blue
        Write-Host "   - README.md: Complete usage guide"
        Write-Host "   - docs/user-guide.md: Detailed instructions"
        
        if ($AlreadyInstalled) {
            Write-Host ""
            Write-Host "Backup Information:" -ForegroundColor Blue
            Write-Host "   Previous version backed up to: $BackupDir"
        }
    } else {
        Write-Host "ERROR: Installation encountered errors. Please check the messages above." -ForegroundColor Red
        Write-Host "Troubleshooting suggestions:" -ForegroundColor Yellow
        Write-Host "   1. Ensure target project is a valid BMad project"
        Write-Host "   2. Check file permissions"
        Write-Host "   3. Try using -Force parameter for forced installation"
        Write-Host "   4. Review installation logs for more information"
    }

} catch {
    Write-Host "ERROR: Installation failed with exception: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}