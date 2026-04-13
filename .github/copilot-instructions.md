# プロジェクト共通 Copilot 指示

<!-- TODO: プロジェクト開始時に技術スタック・命名規則をカスタマイズしてください -->

## 技術スタック

- クラウド: Microsoft Azure
- IaC: Bicep（ARM テンプレートは使わない）
- CI/CD: GitHub Actions
- 言語: [TODO: TypeScript / Python など記載]
- パッケージマネージャ: [TODO: npm / pip など記載]

## コーディング規約

- コメントは日本語で記載する
- エラーハンドリングは必ず実装する
- Azure SDK は最新の `@azure/*` パッケージを使用する
- シークレットは Azure Key Vault 経由で取得し、コードに直接書かない
- 環境変数は `.env.example` に項目だけ追加し、値はコミットしない

## Azure リソース命名規則

<!-- TODO: プロジェクト名のプレフィックスを決めて記載 -->

| リソース種別 | 命名パターン | 例 |
|---|---|---|
| リソースグループ | `rg-{project}-{env}` | `rg-myapp-prod` |
| ストレージアカウント | `st{project}{env}` | `stmyappprod` |
| 関数アプリ | `func-{project}-{env}` | `func-myapp-prod` |
| App Service | `app-{project}-{env}` | `app-myapp-prod` |
| Key Vault | `kv-{project}-{env}` | `kv-myapp-prod` |
| Container Registry | `cr{project}{env}` | `crmyappprod` |

## Bicep 記述方針

- モジュール分割を積極的に使う（`modules/` ディレクトリ以下）
- パラメータファイルは `.bicepparam` 形式を使用（`.parameters.json` は使わない）
- すべてのリソースにタグ（`env`, `project`, `owner`）を付与する
- デプロイ前は `az deployment group what-if` で差分を確認する

## GitHub Actions 方針

- ワークフローファイルは `.github/workflows/` に配置
- シークレットは GitHub Secrets で管理し、ワークフロー内で参照する
- PR へのコメントでデプロイ結果を通知する

## 禁止事項

- 本番環境への手動デプロイ（azd / GitHub Actions 経由のみ許可）
- シークレット・接続文字列のハードコード
- `main` ブランチへの直接プッシュ
