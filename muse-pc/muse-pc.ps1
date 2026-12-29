param(
    [string]$ProjectPath = "",
    [string]$Run = "",
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$ExtraArgs
)
$ErrorActionPreference = 'Stop'
chcp 65001 | Out-Null
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::InputEncoding = [System.Text.Encoding]::UTF8
$env:OPEN_COMPUTER_USE_ALLOW_GLOBAL_POINTER_FALLBACKS = "1"

if ($ProjectPath -ne "") {
    if (-not (Test-Path -LiteralPath $ProjectPath -PathType Container)) {
        Write-Host "Erreur : dossier projet introuvable -> $ProjectPath" -ForegroundColor Red
        exit 1
    }
    Set-Location -LiteralPath $ProjectPath
} elseif ((Get-Location).Path -eq "$env:WINDIR\System32") {
    Set-Location -LiteralPath $env:USERPROFILE
}

$wd = (Get-Location).Path
$baseArgs = @("--agent", "orchestrator", "-m", "opencode/muse-ember-1.1-free")
if ($ExtraArgs -and $ExtraArgs.Count -gt 0) { $baseArgs += $ExtraArgs }

if ($Run -ne "") {
    $runArgs = @("run", "--agent", "orchestrator", "-m", "opencode/muse-ember-1.1-free", "--auto")
    if ($ExtraArgs -and $ExtraArgs.Count -gt 0) { $runArgs += $ExtraArgs }
    $runArgs += $Run
    & opencode @runArgs
    exit $LASTEXITCODE
}

Write-Host "Muse PC (gratuit : OpenCode + Muse Ember 1.1 Free + computer-use)" -ForegroundColor Cyan
Write-Host "Projet courant : $wd" -ForegroundColor Yellow
Write-Host "Orchestrateur actif -> delegue a @dev-lead, @erp-analyst, @learning..." -ForegroundColor DarkGray
Write-Host "Exemple : 'Ouvre Notepad et tape bonjour, puis demande a @erp-analyst...'" -ForegroundColor DarkGray
Write-Host "Commandes : /models (modele), Tab (agent). Astuce : muse-pc 'C:\chemin\projet'" -ForegroundColor DarkGray
& opencode @baseArgs
exit $LASTEXITCODE