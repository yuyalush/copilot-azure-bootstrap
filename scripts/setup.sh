#!/usr/bin/env bash
# =============================================================
# setup.sh — Mac / Linux 初回セットアップスクリプト
# 使い方: ./scripts/setup.sh
# =============================================================

set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
GRAY='\033[0;37m'
NC='\033[0m'

echo ""
echo -e "${CYAN}========================================${NC}"
echo -e "${CYAN}  開発環境セットアップ (Mac/Linux)${NC}"
echo -e "${CYAN}========================================${NC}"
echo ""

# --- 1. 必須ツール確認 ---
echo -e "${YELLOW}[1/5] 必須ツールの確認...${NC}"

ALL_OK=true
check_tool() {
    local cmd=$1
    local label=$2
    if command -v "$cmd" &>/dev/null; then
        local ver
        ver=$("$cmd" --version 2>&1 | head -1)
        echo -e "  ${GREEN}✓ ${label}: ${ver}${NC}"
    else
        echo -e "  ${RED}✗ ${label} が見つかりません${NC}"
        ALL_OK=false
    fi
}

check_tool git   "Git"
check_tool node  "Node.js"
check_tool npm   "npm"
check_tool az    "Azure CLI"

if [ "$ALL_OK" = false ]; then
    echo ""
    echo -e "${RED}不足しているツールをインストールしてから再実行してください。${NC}"
    echo -e "${RED}インストール先は docs/onboarding.md を参照してください。${NC}"
    exit 1
fi

# Node.js バージョン確認
NODE_MAJOR=$(node --version | sed 's/v//' | cut -d. -f1)
if [ "$NODE_MAJOR" -lt 20 ]; then
    echo ""
    echo -e "  ${RED}✗ Node.js 20 以上が必要です（現在: $(node --version)）${NC}"
    echo -e "  ${RED}  https://nodejs.org からインストールしてください。${NC}"
    exit 1
fi

# --- 2. Azure CLI 拡張機能 ---
echo ""
echo -e "${YELLOW}[2/5] Azure CLI 拡張機能のインストール...${NC}"

az extension add --name azure-dev --only-show-errors 2>/dev/null || true
echo -e "  ${GREEN}✓ azure-dev${NC}"

az extension add --name bicep --only-show-errors 2>/dev/null || true
echo -e "  ${GREEN}✓ bicep${NC}"

# --- 3. MCP サーバーの事前インストール ---
echo ""
echo -e "${YELLOW}[3/5] MCP サーバーのインストール...${NC}"

MCP_PACKAGES=(
    "@azure/mcp"
    "@modelcontextprotocol/server-github"
    "@modelcontextprotocol/server-filesystem"
)

for pkg in "${MCP_PACKAGES[@]}"; do
    echo -e "  ${GRAY}インストール中: ${pkg}${NC}"
    npm install -g "$pkg" --quiet 2>/dev/null
    echo -e "  ${GREEN}✓ ${pkg}${NC}"
done

# --- 4. .env ファイルの生成 ---
echo ""
echo -e "${YELLOW}[4/5] 環境変数ファイルの確認...${NC}"

if [ ! -f ".env" ]; then
    cp .env.example .env
    echo -e "  ${GREEN}✓ .env を作成しました${NC}"
    echo -e "  ${YELLOW}→ .env を開いて GITHUB_TOKEN を設定してください${NC}"
else
    echo -e "  ${GRAY}✓ .env は既に存在します（スキップ）${NC}"
fi

# --- 5. MCP 設定を Copilot CLI へ同期 ---
echo ""
echo -e "${YELLOW}[5/5] MCP 設定を Copilot CLI へ同期...${NC}"

COPILOT_DIR="$HOME/.copilot"
MCP_TARGET="$COPILOT_DIR/mcp-config.json"
MCP_SOURCE=".copilot/mcp-config.json"

mkdir -p "$COPILOT_DIR"

if [ -f "$MCP_TARGET" ]; then
    # node を使って既存設定とマージ
    node - <<'EOF'
const fs = require('fs');
const target = process.env.HOME + '/.copilot/mcp-config.json';
const source = '.copilot/mcp-config.json';
const existing = JSON.parse(fs.readFileSync(target, 'utf8'));
const newCfg   = JSON.parse(fs.readFileSync(source, 'utf8'));

let added = 0;
for (const [key, val] of Object.entries(newCfg.mcpServers)) {
    if (!existing.mcpServers[key]) {
        existing.mcpServers[key] = val;
        console.log('  追加: ' + key);
        added++;
    } else {
        console.log('  スキップ（既存）: ' + key);
    }
}
fs.writeFileSync(target, JSON.stringify(existing, null, 2), 'utf8');
EOF
else
    cp "$MCP_SOURCE" "$MCP_TARGET"
    echo -e "  ${GREEN}✓ 新規作成: $MCP_TARGET${NC}"
fi

# --- 完了 ---
echo ""
echo -e "${CYAN}========================================${NC}"
echo -e "${CYAN}  セットアップ完了！${NC}"
echo -e "${CYAN}========================================${NC}"
echo ""
echo "次のステップ:"
echo "  1. .env を開いて GITHUB_TOKEN を設定する"
echo "  2. code . で VSCode を開く"
echo "  3. 推奨拡張機能のインストールを承認する"
echo "  4. docs/onboarding.md のチェックリストを確認する"
echo ""
