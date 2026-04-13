# 導入コンポーネント一覧（コマンド / VSCode 拡張 / MCP / スキル）

このドキュメントは、このリポジトリを使って開発環境をセットアップしたときに関係する要素を、カテゴリごとに一覧化したものです。

- 対象: コマンド、VSCode 機能拡張、MCP サーバー、Agent Skills
- 目的: 何がどこから配布され、どのファイルで定義されているかを素早く確認する

---

## 1. コマンド / CLI

### 1-1. 前提として必要なコマンド

| 項目 | 役割 | 配布元 / 公式リンク | このリポジトリでの情報源 |
|---|---|---|---|
| Git (`git`) | ソースコード管理、クローン、コミット | https://git-scm.com | [docs/onboarding.md](onboarding.md) |
| Node.js (`node`) | MCP 関連パッケージ実行のランタイム | https://nodejs.org | [docs/onboarding.md](onboarding.md), [scripts/setup.sh](../scripts/setup.sh), [scripts/setup.ps1](../scripts/setup.ps1) |
| npm (`npm`) | MCP パッケージのグローバルインストール | https://docs.npmjs.com/cli | [scripts/setup.sh](../scripts/setup.sh), [scripts/setup.ps1](../scripts/setup.ps1) |
| Azure CLI (`az`) | Azure 操作、認証、デプロイ確認 | https://learn.microsoft.com/cli/azure/install-azure-cli | [docs/onboarding.md](onboarding.md), [scripts/setup.sh](../scripts/setup.sh), [scripts/setup.ps1](../scripts/setup.ps1) |
| VSCode CLI (`code`) | ワークスペースを VSCode で起動 | https://code.visualstudio.com/docs/editor/command-line | [docs/onboarding.md](onboarding.md) |

### 1-2. セットアップ時に追加設定される CLI 関連項目

| 項目 | 役割 | 配布元 / 公式リンク | このリポジトリでの情報源 |
|---|---|---|---|
| Azure CLI 拡張 `azure-dev` | Azure 開発向け CLI 拡張 | https://learn.microsoft.com/cli/azure/azure-dev?view=azure-cli-latest | [scripts/setup.sh](../scripts/setup.sh), [scripts/setup.ps1](../scripts/setup.ps1) |
| Azure CLI 拡張 `bicep` | Bicep のビルドやデコンパイル等 | https://learn.microsoft.com/cli/azure/bicep?view=azure-cli-latest | [scripts/setup.sh](../scripts/setup.sh), [scripts/setup.ps1](../scripts/setup.ps1) |
| Copilot CLI スラッシュコマンド (`/skills list`, `/mcp show`) | スキル一覧確認、MCP 接続確認 | https://docs.github.com/en/copilot | [docs/onboarding.md](onboarding.md) |

---

## 2. VSCode 機能拡張（推奨）

以下は [.vscode/extensions.json](../.vscode/extensions.json) で配布される推奨拡張です。

| 拡張 ID | 用途 | Marketplace |
|---|---|---|
| `github.copilot` | コード補完 | https://marketplace.visualstudio.com/items?itemName=github.copilot |
| `github.copilot-chat` | Copilot Chat / Agent モード | https://marketplace.visualstudio.com/items?itemName=github.copilot-chat |
| `ms-vscode.vscode-node-azure-pack` | Azure Tools 拡張パック（Azure 開発向け機能を一括導入） | https://marketplace.visualstudio.com/items?itemName=ms-vscode.vscode-node-azure-pack |
| `ms-azuretools.vscode-azureresourcegroups` | Azure リソース参照 | https://marketplace.visualstudio.com/items?itemName=ms-azuretools.vscode-azureresourcegroups |
| `ms-azuretools.vscode-azurefunctions` | Azure Functions 開発支援 | https://marketplace.visualstudio.com/items?itemName=ms-azuretools.vscode-azurefunctions |
| `ms-azuretools.vscode-azurestaticwebapps` | Azure Static Web Apps 支援 | https://marketplace.visualstudio.com/items?itemName=ms-azuretools.vscode-azurestaticwebapps |
| `ms-azuretools.azure-dev` | Azure Developer CLI 支援 | https://marketplace.visualstudio.com/items?itemName=ms-azuretools.azure-dev |
| `ms-vscode.azurecli` | Azure CLI 支援 | https://marketplace.visualstudio.com/items?itemName=ms-vscode.azurecli |
| `ms-azuretools.vscode-bicep` | Bicep 言語サポート | https://marketplace.visualstudio.com/items?itemName=ms-azuretools.vscode-bicep |
| `hashicorp.terraform` | Terraform サポート | https://marketplace.visualstudio.com/items?itemName=hashicorp.terraform |
| `ms-vscode-remote.remote-containers` | Dev Containers | https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers |
| `github.vscode-github-actions` | GitHub Actions 編集支援 | https://marketplace.visualstudio.com/items?itemName=github.vscode-github-actions |
| `esbenp.prettier-vscode` | フォーマッター | https://marketplace.visualstudio.com/items?itemName=esbenp.prettier-vscode |
| `dbaeumer.vscode-eslint` | ESLint | https://marketplace.visualstudio.com/items?itemName=dbaeumer.vscode-eslint |
| `ms-python.python` | Python 開発支援 | https://marketplace.visualstudio.com/items?itemName=ms-python.python |

---

## 3. MCP サーバー

### 3-1. 構成と配布元

| サーバー名 | npm パッケージ | 用途 | 配布元リンク | 定義ファイル |
|---|---|---|---|---|
| `azure-mcp` | `@azure/mcp` | Azure リソース操作 | https://www.npmjs.com/package/@azure/mcp | [.vscode/mcp.json](../.vscode/mcp.json), [.copilot/mcp-config.json](../.copilot/mcp-config.json) |
| `github-mcp` | `@modelcontextprotocol/server-github` | GitHub Issues/PR 操作 | https://www.npmjs.com/package/@modelcontextprotocol/server-github | [.vscode/mcp.json](../.vscode/mcp.json), [.copilot/mcp-config.json](../.copilot/mcp-config.json) |
| `filesystem-mcp` | `@modelcontextprotocol/server-filesystem` | ローカルファイル操作 | https://www.npmjs.com/package/@modelcontextprotocol/server-filesystem | [.vscode/mcp.json](../.vscode/mcp.json), [.copilot/mcp-config.json](../.copilot/mcp-config.json) |

### 3-2. 補足

- セットアップスクリプトで上記 npm パッケージをグローバルインストールします。
- Copilot CLI では `.copilot/mcp-config.json` の内容が `~/.copilot/mcp-config.json` に同期されます。
- MCP の仕様全体は Model Context Protocol の公式サイトを参照してください。
  - https://modelcontextprotocol.io

---

## 4. Agent Skills

このリポジトリには以下のプロジェクト共通スキルが含まれています。

| スキル名 | 主な用途 | 定義ファイル |
|---|---|---|
| `azure-deploy` | Azure へのデプロイ手順（azd / what-if / デプロイ後確認） | [.github/skills/azure-deploy/SKILL.md](../.github/skills/azure-deploy/SKILL.md) |
| `bicep-authoring` | Bicep 記述規約（モジュール分割、タグ、.bicepparam） | [.github/skills/bicep-authoring/SKILL.md](../.github/skills/bicep-authoring/SKILL.md) |
| `github-actions-debug` | GitHub Actions 失敗時の調査手順 | [.github/skills/github-actions-debug/SKILL.md](../.github/skills/github-actions-debug/SKILL.md) |
| `tooling-maintenance` | 推奨拡張機能・MCP・スキルの月次見直し | [.github/skills/tooling-maintenance/SKILL.md](../.github/skills/tooling-maintenance/SKILL.md) |

補足リンク:

- GitHub Copilot のカスタマイズ全般: https://docs.github.com/en/copilot/concepts/prompting/response-customization
- カスタム指示のサポート範囲: https://docs.github.com/en/copilot/reference/custom-instructions-support

---

## 5. 参照関係まとめ

- セットアップ手順の起点: [docs/onboarding.md](onboarding.md)
- VSCode 側 MCP 定義: [.vscode/mcp.json](../.vscode/mcp.json)
- Copilot CLI 側 MCP 定義ソース: [.copilot/mcp-config.json](../.copilot/mcp-config.json)
- 推奨拡張定義: [.vscode/extensions.json](../.vscode/extensions.json)
- セットアップスクリプト: [scripts/setup.sh](../scripts/setup.sh), [scripts/setup.ps1](../scripts/setup.ps1)
- リポジトリ共通 Copilot 指示: [.github/copilot-instructions.md](../.github/copilot-instructions.md)

---

## 6. 月次メンテナンス記録

このセクションは、推奨拡張機能・MCP・スキルの定期見直し結果を残すための履歴です。

### 6-1. 運用ルール（MVP）

- 実施頻度: 毎月 1 回
- 判定優先度: 公式推奨の有無を最優先
- 実行方式: Copilot スキルで評価し、最終判断は人手承認
- スキル: `.github/skills/tooling-maintenance/SKILL.md`

### 6-2. 記録テンプレート

| 判定日 | 判定者 | 対象カテゴリ | 判定 | 対応内容 | 根拠リンク | PR/Issue |
|---|---|---|---|---|---|---|
| YYYY-MM-DD | @name | Extensions / MCP / Skills | 継続 / 要検討 / 置換提案 | 例: 継続（変更なし） | 公式ドキュメントURL | URL または `-` |

### 6-3. 直近レビュー

| 判定日 | 判定者 | 対象カテゴリ | 判定 | 対応内容 | 根拠リンク | PR/Issue |
|---|---|---|---|---|---|---|
| 2026-04-13 | @maintainer | Extensions / MCP / Skills | 継続 + 一部追加 | `ms-vscode.vscode-node-azure-pack` を推奨拡張へ追加。MCP と Skills は変更なし。 | https://marketplace.visualstudio.com/items?itemName=ms-vscode.vscode-node-azure-pack , https://github.com/microsoft/vscode-node-azure-pack | - |
