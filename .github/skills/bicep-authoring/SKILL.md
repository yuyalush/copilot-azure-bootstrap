---
name: bicep-authoring
description: >
  Bicep ファイルを作成・編集する場合に使用する。
  モジュール分割・パラメータ・タグ付けの命名規約と記述パターンを含む。
  「Bicep を書いて」「インフラを定義して」「IaC」などのキーワードで自動ロードされる。
---

# Bicep 記述規約

## ディレクトリ構成

```
infra/
├── main.bicep          # エントリポイント
├── main.bicepparam     # パラメータファイル（環境別）
└── modules/
    ├── storage.bicep
    ├── functions.bicep
    └── keyvault.bicep
```

## 必須タグ（すべてのリソースに付与）

```bicep
param environmentName string
param projectName string
param ownerEmail string

var tags = {
  env: environmentName
  project: projectName
  owner: ownerEmail
}
```

## モジュールの書き方

```bicep
// main.bicep でのモジュール呼び出し例
module storage 'modules/storage.bicep' = {
  name: 'storageDeployment'
  params: {
    name: 'st${projectName}${environmentName}'
    location: location
    tags: tags
  }
}
```

## パラメータファイル（.bicepparam 形式）

```bicep
// main.bicepparam
using './main.bicep'

param environmentName = 'dev'
param projectName = 'myapp'
param ownerEmail = 'team@example.com'
param location = 'japaneast'
```

## デプロイ前の差分確認

```bash
az deployment group what-if \
  --resource-group rg-{project}-{env} \
  --template-file infra/main.bicep \
  --parameters infra/main.bicepparam
```

## 禁止事項

- `.parameters.json` は使わない（`.bicepparam` に統一）
- `hardcoded` な接続文字列・シークレットは書かない
- ARM テンプレートは使わない（Bicep に統一）
