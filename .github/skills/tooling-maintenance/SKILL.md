---
name: tooling-maintenance
description: >
  推奨拡張機能・MCP・スキルの定期メンテナンスを行う場合に使用する。
  収集、評価、差分提案、記録更新の手順を提供する。
  「月次メンテナンス」「ツール見直し」「拡張機能の更新評価」などで自動ロードされる。
---

# ツーリング定期メンテナンス手順

## 対象

- VSCode 推奨拡張機能（`.vscode/extensions.json`）
- MCP 構成（`.vscode/mcp.json`, `.copilot/mcp-config.json`）
- Agent Skills（`.github/skills/*/SKILL.md`）

## 運用方針（MVP）

- 実施頻度は毎月 1 回
- 最優先判定は「公式推奨の有無」
- 変更反映前に必ず人手承認を行う
- 変更がない場合でも記録を残す

## 標準フロー

1. 収集
2. 評価
3. 差分提案
4. 承認
5. 反映
6. 記録

### 1. 収集

以下を確認して、現行構成の一覧を作成する。

- `.vscode/extensions.json`
- `.vscode/mcp.json`
- `.copilot/mcp-config.json`
- `.github/skills/` 配下
- `docs/tooling-inventory.md`

### 2. 評価

対象ごとに、次の順で判定する。

1. 公式推奨の有無（最優先）
2. セキュリティ情報（脆弱性、サポート終了）
3. 更新頻度・保守状態
4. 既存環境との互換性

### 3. 差分提案

置換候補や追加候補がある場合、以下を必ず提示する。

- 変更対象ファイル
- 変更理由
- 根拠リンク（公式ドキュメント優先）
- 影響範囲
- ロールバック方法

### 4. 承認

MVP 運用では、変更適用前に必ずメンテナンス担当者の承認を得る。

### 5. 反映

承認後に必要なファイルを更新する。

- `.vscode/extensions.json`
- `.vscode/mcp.json`
- `.copilot/mcp-config.json`
- `.github/skills/*/SKILL.md`
- `docs/tooling-inventory.md`
- `docs/onboarding.md`（必要な場合のみ）

### 6. 記録

実施後は `docs/tooling-inventory.md` の「月次メンテナンス記録」に必ず追記する。

## 判定テンプレート

```markdown
### メンテナンス結果（YYYY-MM）

- 対象: Extensions / MCP / Skills
- 総合判定: 継続 / 要検討 / 置換提案

#### 評価詳細

| 対象 | 現行 | 判定 | 対応方針 | 根拠リンク |
|---|---|---|---|---|
| extension-id or package-name | version/設定 | 継続/要検討/置換提案 | 変更なし/追加/置換 | URL |

#### 提案差分

- 変更ファイル: path/to/file
- 要約: 何をどう変更するか
- 影響: 開発フロー、既存環境、CI/CD への影響
- ロールバック: 元に戻す手順
```

## 呼び出し例

- `/tooling-maintenance を使って今月のメンテナンスを実施してください`
- `/tooling-maintenance を使って推奨拡張機能の置換候補を評価してください`
- `/tooling-maintenance を使って MCP 構成の見直し結果を記録してください`

## チェックリスト

- [ ] 現行一覧を最新化した
- [ ] 公式推奨を確認した
- [ ] 判定理由と根拠リンクを記録した
- [ ] 変更前に人手承認を取得した
- [ ] 変更後に記録を更新した
