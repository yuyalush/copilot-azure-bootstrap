---
name: github-actions-debug
description: >
  GitHub Actions ワークフローの失敗を調査・修正する場合に使用する。
  ログの読み方、よくある失敗パターン、デバッグ手順を含む。
  「Actions が失敗した」「ワークフローのエラー」などのキーワードで自動ロードされる。
---

# GitHub Actions デバッグ手順

## 調査の流れ

1. GitHub MCP Server の `list_workflow_runs` でワークフロー実行一覧を確認
2. 失敗したジョブのログを `get_job_logs` で取得
3. エラーメッセージから原因を特定
4. 修正して再実行

## よくある失敗パターン

### Azure 認証エラー

```
Error: Login failed with Error: Using auth-type: SERVICE_PRINCIPAL.
```

**原因:** GitHub Secrets の `AZURE_CREDENTIALS` が古いか未設定。

**対処:**
```bash
# サービスプリンシパルを再発行
az ad sp create-for-rbac \
  --name "sp-{project}-github" \
  --role contributor \
  --scopes /subscriptions/{subscription-id}/resourceGroups/rg-{project}-{env} \
  --json-auth
```

出力を GitHub Secrets の `AZURE_CREDENTIALS` に設定する。

### Bicep デプロイエラー

```
ERROR: {"code":"InvalidTemplateDeployment"...}
```

**対処:**
1. ローカルで `az deployment group what-if` を実行して詳細を確認
2. エラーメッセージの `details` 配列を確認する

### パーミッションエラー

```
The client does not have authorization to perform action
```

**対処:**
```bash
# サービスプリンシパルのロール確認
az role assignment list --assignee <sp-client-id> --output table
```

## デバッグ用ワークフロー設定

一時的なデバッグが必要な場合に追加する。

```yaml
- name: Debug - List environment
  run: |
    echo "GITHUB_REF: $GITHUB_REF"
    echo "GITHUB_SHA: $GITHUB_SHA"
    az account show
    az group list --output table
```

## ワークフロー手動再実行

```bash
# GitHub CLI で再実行
gh run rerun <run-id> --failed
```
