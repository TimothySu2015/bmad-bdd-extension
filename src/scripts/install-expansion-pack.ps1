# BMad BDD Extension - Expansion Pack Installation Script (PowerShell)
# Install BDD extension as BMad expansion pack

param(
    [switch]$Force
)

# Display Header
Write-Host ""
Write-Host "================================================================" -ForegroundColor Blue
Write-Host "                   BMad BDD Expansion Pack                     " -ForegroundColor Blue
Write-Host "                   Installation Script v1.0.0                 " -ForegroundColor Blue
Write-Host "================================================================" -ForegroundColor Blue
Write-Host ""

# Set paths
$BmadMethodDir = Join-Path $HOME "bmad-method"
$ExpansionPacksDir = Join-Path $BmadMethodDir "expansion-packs"
$BddPackDir = Join-Path $ExpansionPacksDir "bmad-bdd-extension"

Write-Host "Target Path: $BddPackDir" -ForegroundColor Blue

# Check if BMad Method directory exists
if (-Not (Test-Path $BmadMethodDir)) {
    Write-Host "WARNING: BMad Method directory does not exist, creating $BmadMethodDir" -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $BmadMethodDir -Force | Out-Null
}

# Create expansion-packs directory
Write-Host "Creating expansion packs directory..." -ForegroundColor Blue
New-Item -ItemType Directory -Path $ExpansionPacksDir -Force | Out-Null

# Check if already exists
if (Test-Path $BddPackDir) {
    Write-Host "WARNING: Detected existing BDD expansion pack" -ForegroundColor Yellow
    if (-Not $Force) {
        $response = Read-Host "Do you want to overwrite the existing installation? (y/N)"
        if ($response -notmatch "^[Yy]$") {
            Write-Host "Installation cancelled" -ForegroundColor Blue
            exit 0
        }
    }
    
    Write-Host "Backing up existing installation..." -ForegroundColor Yellow
    $BackupDir = "$BddPackDir-backup-" + (Get-Date -Format "yyyyMMdd-HHmmss")
    Move-Item $BddPackDir $BackupDir
    Write-Host "SUCCESS: Backup completed: $BackupDir" -ForegroundColor Green
}

try {
    # Create BDD expansion pack directory
    Write-Host "Installing BDD expansion pack..." -ForegroundColor Blue
    New-Item -ItemType Directory -Path $BddPackDir -Force | Out-Null

    # Copy all files (except install scripts)
    Write-Host "Copying expansion pack files..." -ForegroundColor Blue
    
    $SourceDir = Split-Path -Parent $MyInvocation.MyCommand.Path | Split-Path -Parent
    
    Copy-Item (Join-Path $SourceDir "agents") $BddPackDir -Recurse -Force
    Copy-Item (Join-Path $SourceDir "tasks") $BddPackDir -Recurse -Force
    Copy-Item (Join-Path $SourceDir "workflows") $BddPackDir -Recurse -Force
    Copy-Item (Join-Path $SourceDir "templates") $BddPackDir -Recurse -Force
    Copy-Item (Join-Path $SourceDir "adapters") $BddPackDir -Recurse -Force
    Copy-Item (Join-Path $SourceDir "docs") $BddPackDir -Recurse -Force
    Copy-Item (Join-Path $SourceDir "config.yaml") $BddPackDir -Force
    Copy-Item (Join-Path $SourceDir ".bmad-extension.yaml") $BddPackDir -Force
    Copy-Item (Join-Path $SourceDir "package.json") $BddPackDir -Force
    Copy-Item (Join-Path $SourceDir "CHANGELOG.md") $BddPackDir -Force
    Copy-Item (Join-Path $SourceDir "LICENSE") $BddPackDir -Force

    Write-Host "SUCCESS: BDD expansion pack installation completed" -ForegroundColor Green

    # Verify installation
    Write-Host "Verifying installation..." -ForegroundColor Blue

    $RequiredFiles = @(
        (Join-Path $BddPackDir "agents\bdd-sm.md"),
        (Join-Path $BddPackDir "tasks\create-bdd-story.md"),
        (Join-Path $BddPackDir "config.yaml")
    )

    $VerificationPassed = $true
    foreach ($file in $RequiredFiles) {
        if (-Not (Test-Path $file)) {
            Write-Host "ERROR: File verification failed: $(Split-Path $file -Leaf)" -ForegroundColor Red
            $VerificationPassed = $false
        } else {
            Write-Host "SUCCESS: $(Split-Path $file -Leaf)" -ForegroundColor Green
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
        Write-Host "BMad BDD Expansion Pack installation completed successfully!" -ForegroundColor Green
        Write-Host ""
        Write-Host "Usage:" -ForegroundColor Blue
        Write-Host "1. In any BMad project, execute:" -ForegroundColor Yellow
        Write-Host "   *agent bdd-sm"
        Write-Host ""
        Write-Host "2. Or through BMad Orchestrator:" -ForegroundColor Yellow
        Write-Host "   *agent bmad-orchestrator"
        Write-Host "   'I want to use BDD approach for development'"
        Write-Host ""
        Write-Host "3. Direct BDD task execution:" -ForegroundColor Yellow
        Write-Host "   *task create-bdd-story"
        Write-Host ""
        Write-Host "More Information:" -ForegroundColor Blue
        Write-Host "   - Expansion pack location: $BddPackDir"
        Write-Host "   - Documentation: $BddPackDir\docs\quick-start.md"
    } else {
        Write-Host "ERROR: Installation encountered errors. Please check the messages above." -ForegroundColor Red
    }

} catch {
    Write-Host "ERROR: Installation failed with exception: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}