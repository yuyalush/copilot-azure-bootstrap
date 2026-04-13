---
name: azure-deploy
description: >
  Azure へのデプロイ作業を行う場合に使用する。
  azd コマンド、Bicep の what-if 確認、GitHub Actions によるデプロイ手順を含む。
  「デプロイして」「本番に上げて」「azd で」などのキーワードで自動ロードされる。
---

# Azure デプロイ手順

## 事前確認

デプロイ前に必ず以下を確認する。

1. `az account show` で正しいサブスクリプションが選択されているか確認
2. Bicep の what-if で差分を確認

```bash
az deployment group what-if \
  --resource-group rg-{project}-{env} \
  --template-file infra/main.bicep \
  --parameters infra/main.bicepparam
```

## azd を使ったデプロイ

### 初回認証

```bash
azd auth login --use-device-code
```

### 初回デプロイ（プロビジョニング＋デプロイ）

```bash
azd up
```

### 2 回目以降（コードのみ更新）

```bash
azd deploy
```

### 環境を指定してデプロイ

```bash
azd env select <env-name>   # dev / stg / prod
azd deploy
```

## デプロイ後の確認

```bash
# 関数アプリのログ確認
az functionapp logs tail --name func-{project}-{env} --resource-group rg-{project}-{env}

# リソースの状態確認
az resource list --resource-group rg-{project}-{env} --output table
```

## デプロイチェックリスト

- [ ] what-if の差分に意図しないリソース削除がないか確認
- [ ] Key Vault のシークレットが最新か確認
- [ ] GitHub Actions の最新ワークフロー実行が成功しているか確認
- [ ] デプロイ後に動作確認を実施
