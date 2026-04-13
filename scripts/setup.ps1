# =============================================================
# setup.ps1 — Windows 初回セットアップスクリプト
# 使い方: .\scripts\setup.ps1
# =============================================================

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  開発環境セットアップ (Windows)" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# --- 1. 必須ツール確認 ---
Write-Host "[1/5] 必須ツールの確認..." -ForegroundColor Yellow

$tools = @(
    @{ Name = "git";  Label = "Git" },
    @{ Name = "node"; Label = "Node.js" },
    @{ Name = "npm";  Label = "npm" },
    @{ Name = "az";   Label = "Azure CLI" }
)

$allOk = $true
foreach ($tool in $tools) {
    if (Get-Command $tool.Name -ErrorAction SilentlyContinue) {
        $ver = & $tool.Name --version 2>&1 | Select-Object -First 1
        Write-Host "  ✓ $($tool.Label): $ver" -ForegroundColor Green
    } else {
        Write-Host "  ✗ $($tool.Label) が見つかりません" -ForegroundColor Red
        $allOk = $false
    }
}

if (-not $allOk) {
    Write-Host ""
    Write-Host "不足しているツールをインストールしてから再実行してください。" -ForegroundColor Red
    Write-Host "インストール先は docs/onboarding.md を参照してください。" -ForegroundColor Red
    exit 1
}

# Node.js バージョン確認
$nodeVer = (node --version).TrimStart("v").Split(".")[0]
if ([int]$nodeVer -lt 20) {
    Write-Host ""
    Write-Host "  ✗ Node.js 20 以上が必要です（現在: v$nodeVer）" -ForegroundColor Red
    Write-Host "  https://nodejs.org からインストールしてください。" -ForegroundColor Red
    exit 1
}

# --- 2. Azure CLI 拡張機能 ---
Write-Host ""
Write-Host "[2/5] Azure CLI 拡張機能のインストール..." -ForegroundColor Yellow

az extension add --name azure-dev --only-show-errors 2>&1 | Out-Null
Write-Host "  ✓ azure-dev" -ForegroundColor Green

az extension add --name bicep --only-show-errors 2>&1 | Out-Null
Write-Host "  ✓ bicep" -ForegroundColor Green

# --- 3. MCP サーバーの事前インストール ---
Write-Host ""
Write-Host "[3/5] MCP サーバーのインストール..." -ForegroundColor Yellow

$mcpPackages = @(
    "@azure/mcp",
    "@modelcontextprotocol/server-github",
    "@modelcontextprotocol/server-filesystem"
)

foreach ($pkg in $mcpPackages) {
    Write-Host "  インストール中: $pkg" -ForegroundColor Gray
    npm install -g $pkg --quiet 2>&1 | Out-Null
    Write-Host "  ✓ $pkg" -ForegroundColor Green
}

# --- 4. .env ファイルの生成 ---
Write-Host ""
Write-Host "[4/5] 環境変数ファイルの確認..." -ForegroundColor Yellow

if (-not (Test-Path ".env")) {
    Copy-Item ".env.example" ".env"
    Write-Host "  ✓ .env を作成しました" -ForegroundColor Green
    Write-Host "  → .env を開いて GITHUB_TOKEN を設定してください" -ForegroundColor Yellow
} else {
    Write-Host "  ✓ .env は既に存在します（スキップ）" -ForegroundColor Gray
}

# --- 5. MCP 設定を Copilot CLI へ同期 ---
Write-Host ""
Write-Host "[5/5] MCP 設定を Copilot CLI へ同期..." -ForegroundColor Yellow

$copilotDir = "$env:USERPROFILE\.copilot"
$mcpTarget  = "$copilotDir\mcp-config.json"
$mcpSource  = ".copilot\mcp-config.json"

if (-not (Test-Path $copilotDir)) {
    New-Item -ItemType Directory -Path $copilotDir | Out-Null
}

if (Test-Path $mcpTarget) {
    # 既存設定とマージ（上書きではなく追記）
    $existing   = Get-Content $mcpTarget   -Raw | ConvertFrom-Json
    $newServers = Get-Content $mcpSource   -Raw | ConvertFrom-Json

    foreach ($key in $newServers.mcpServers.PSObject.Properties.Name) {
        if (-not $existing.mcpServers.PSObject.Properties[$key]) {
            $existing.mcpServers | Add-Member `
                -NotePropertyName $key `
                -NotePropertyValue $newServers.mcpServers.$key
            Write-Host "  ✓ 追加: $key" -ForegroundColor Green
        } else {
            Write-Host "  ✓ スキップ（既存）: $key" -ForegroundColor Gray
        }
    }
    $existing | ConvertTo-Json -Depth 10 | Set-Content $mcpTarget -Encoding UTF8
} else {
    Copy-Item $mcpSource $mcpTarget
    Write-Host "  ✓ 新規作成: $mcpTarget" -ForegroundColor Green
}

# --- 完了 ---
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  セットアップ完了！" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "次のステップ:" -ForegroundColor White
Write-Host "  1. .env を開いて GITHUB_TOKEN を設定する"
Write-Host "  2. code . で VSCode を開く"
Write-Host "  3. 推奨拡張機能のインストールを承認する"
Write-Host "  4. docs/onboarding.md のチェックリストを確認する"
Write-Host ""
