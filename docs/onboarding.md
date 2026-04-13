# 開発環境 オンボーディングガイド

> このドキュメントはプロジェクトリポジトリをクローンした後に、
> 開発環境を整えるための手順書です。初回のみ実施してください。

---

## 目次

1. [前提ツールの確認](#1-前提ツールの確認)
2. [リポジトリのクローン](#2-リポジトリのクローン)
3. [セットアップスクリプトの実行](#3-セットアップスクリプトの実行)
4. [VSCode の初期設定](#4-vscode-の初期設定)
5. [GitHub Copilot の確認](#5-github-copilot-の確認)
6. [MCP サーバーの確認](#6-mcp-サーバーの確認)
7. [Azure 接続の確認](#7-azure-接続の確認)
8. [動作確認チェックリスト](#8-動作確認チェックリスト)
9. [トラブルシューティング](#9-トラブルシューティング)
10. [定期メンテナンス（運用担当者向け）](#10-定期メンテナンス運用担当者向け)

---

## 1. 前提ツールの確認

以下のツールを事前にインストールしてください。
バージョンが古い場合は更新を推奨します。

| ツール | 最低バージョン | インストール先 |
|---|---|---|
| Git | 2.40 以上 | https://git-scm.com |
| Node.js | 20 LTS 以上 | https://nodejs.org |
| Azure CLI | 2.60 以上 | https://learn.microsoft.com/cli/azure/install-azure-cli |
| VSCode | 1.95 以上 | https://code.visualstudio.com |

インストール後、ターミナルで以下を実行してバージョンを確認します。

```bash
git --version
node --version
az --version
code --version
```

---

## 2. リポジトリのクローン

```bash
# TODO: URL をプロジェクトのリポジトリに変更してください
git clone https://github.com/<org>/<project-repo>.git
cd <project-repo>
```

---

## 3. セットアップスクリプトの実行

クローンしたフォルダのルートで、OS に合わせて実行してください。

**Windows（PowerShell）**
```powershell
# 初回のみ実行ポリシーの変更が必要な場合があります
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
.\scripts\setup.ps1
```

**Mac / Linux**
```bash
chmod +x ./scripts/setup.sh
./scripts/setup.sh
```

スクリプトが行うこと：

- 必須ツールの存在確認（不足があれば中断）
- Azure CLI 拡張機能（`azure-dev`, `bicep`）のインストール
- MCP サーバーパッケージのグローバルインストール
- `.env` ファイルの雛形生成
- MCP 設定を `~/.copilot/mcp-config.json` へ同期（Copilot CLI 用）

---

## 4. VSCode の初期設定

### 4-1. VSCode でフォルダを開く

```bash
code .
```

### 4-2. 推奨拡張機能のインストール

VSCode を開くと右下に以下のポップアップが表示されます。

> 「このリポジトリには拡張機能の推奨があります。インストールしますか？」

**「すべてインストール」をクリックしてください。**

表示されない場合は手動で行います。

1. コマンドパレット（`Ctrl+Shift+P` / `Cmd+Shift+P`）を開く
2. `Extensions: Show Recommended Extensions` を実行
3. 表示された拡張機能をすべてインストール

### 4-3. 個人設定について

`.vscode/settings.json` はチーム共通設定です。**直接編集しないでください。**
フォントサイズ・テーマ・キーバインドなどの個人設定は
VSCode のユーザー設定（以下のパス）で管理してください。

| OS | ユーザー設定ファイルのパス |
|---|---|
| Windows | `%APPDATA%\Code\User\settings.json` |
| Mac | `~/Library/Application Support/Code/User/settings.json` |
| Linux | `~/.config/Code/User/settings.json` |

### 4-4. Agent Skills の確認

`.github/skills/` フォルダにプロジェクト共通スキルが含まれています。
VSCode と Copilot CLI の両方でクローンするだけで自動的に有効になります。

利用可能なスキルを確認するには：

**VSCode の場合**

Copilot Chat で `/skills` と入力するとスキル一覧が表示されます。

**Copilot CLI の場合**

```bash
copilot
/skills list
```

スキルを明示的に呼び出す場合はスラッシュコマンドを使います。

```
/azure-deploy を使って dev 環境にデプロイしてください
```

---

## 5. GitHub Copilot の確認

### 5-1. ライセンスの確認

GitHub アカウントに Copilot ライセンスが割り当てられているか確認します。
https://github.com/settings/copilot

ライセンスがない場合は管理者に連絡してください。

### 5-2. VSCode へのサインイン

1. VSCode 左下のアカウントアイコンをクリック
2. 「GitHub でサインイン」を選択
3. ブラウザで認証を完了する

### 5-3. Copilot Chat の動作確認

1. サイドバーの Copilot Chat アイコンをクリック（または `Ctrl+Alt+I`）
2. 以下を入力して応答が返ることを確認する

```
このプロジェクトの技術スタックを教えてください
```

`.github/copilot-instructions.md` の内容を踏まえた回答が返れば正常です。

### 5-4. エージェントモードの確認

Copilot Chat の入力欄左側のモード切替で **「Agent」** が選択できることを確認します。
表示されない場合は VSCode を最新版に更新してください。

---

## 6. MCP サーバーの確認

> **Copilot CLI を使う場合：**
> セットアップスクリプトが `~/.copilot/mcp-config.json` に自動で MCP 設定を
> コピーします。スクリプト実行済みであれば追加作業は不要です。
> 確認コマンド：
> ```bash
> copilot
> /mcp show
> ```

### 6-1. 環境変数の設定

`.env` ファイルを開き、必要な値を設定します。

```bash
# .env
GITHUB_TOKEN=ghp_xxxxxxxxxxxxxxxxxxxx   # GitHub Personal Access Token
```

**GitHub Token の発行手順：**

1. https://github.com/settings/tokens/new にアクセス
2. スコープは `repo`, `read:org` を選択
3. 生成されたトークンを `.env` に貼り付ける

> ⚠️ `.env` は `.gitignore` に含まれています。**絶対にコミットしないでください。**

### 6-2. MCP サーバーの起動確認（VSCode）

1. コマンドパレットで `MCP: List Servers` を実行
2. 以下のサーバーが表示されることを確認する

| サーバー名 | 用途 |
|---|---|
| `azure-mcp` | Azure リソースの操作・参照 |
| `github-mcp` | GitHub Issues・PR の操作 |
| `filesystem-mcp` | ローカルファイルの読み書き |

3. 各サーバーの Status が **Running** になっていることを確認する

### 6-3. MCP の動作確認

Copilot Chat（Agent モード）で以下を試してください。

```
Azure サブスクリプションの一覧を表示してください
```

Azure へのアクセス結果が返れば MCP が正常に動作しています。

---

## 7. Azure 接続の確認

### 7-1. Azure CLI ログイン

```bash
az login --use-device-code
```

表示されたコードを https://microsoft.com/devicelogin で入力してサインインします。
プロジェクト用の Azure アカウントを使用してください。

### 7-2. サブスクリプションの確認

```bash
az account show
```

正しいサブスクリプションが表示されない場合は切り替えます。

```bash
az account list --output table
az account set --subscription "<サブスクリプションID>"
```

### 7-3. 権限の確認

管理者から付与されたロールを確認します。

```bash
az role assignment list --assignee <自分のメールアドレス> --output table
```

想定ロールはプロジェクトの管理者に確認してください。

---

## 8. 動作確認チェックリスト

セットアップ完了後、以下をすべて確認してください。

```
[ ] git --version が表示される
[ ] node --version が 20 以上である
[ ] az --version が表示される
[ ] VSCode の推奨拡張機能がすべてインストールされている
[ ] GitHub アカウントで VSCode にサインインしている
[ ] Copilot Chat で応答が返る
[ ] Copilot Chat で Agent モードが選択できる
[ ] /skills list でプロジェクトスキルが表示される
[ ] MCP サーバーが 3 つすべて Running になっている
[ ] az login --use-device-code が完了している
[ ] 正しい Azure サブスクリプションが選択されている
```

すべてにチェックが入ったら開発を開始できます。
不明点は Slack の `#dev-environment` チャンネルで質問してください。

---

## 9. トラブルシューティング

### Copilot Chat が応答しない

- VSCode のアカウントサインインを確認する
- `GitHub Copilot` 拡張機能が有効になっているか確認する
- VSCode を再起動する

### MCP サーバーが Running にならない

Node.js のバージョンが古い場合に起きやすいです。

```bash
node --version  # 20 以上であること
```

古い場合は Node.js を更新後、VSCode を再起動してください。
それでも解決しない場合は VSCode の出力パネルで `MCP` チャンネルのログを確認してください。

### `GITHUB_TOKEN` が読み込まれない

`.env` ファイルの場所とフォーマットを確認してください。

```bash
# NG: スペースを入れない
GITHUB_TOKEN = ghp_xxx

# OK
GITHUB_TOKEN=ghp_xxx
```

VSCode を完全に閉じて再度 `code .` で開くと反映されることがあります。

### Copilot CLI で MCP サーバーが見つからない

セットアップスクリプトを再実行してください。
手動で確認する場合：

```bash
cat ~/.copilot/mcp-config.json
```

ファイルが存在しない場合は手動でコピーします。

```bash
# Mac/Linux
cp .copilot/mcp-config.json ~/.copilot/mcp-config.json

# Windows PowerShell
Copy-Item .copilot\mcp-config.json "$env:USERPROFILE\.copilot\mcp-config.json"
```

### スキルが `/skills list` に表示されない

`.github/skills/` ディレクトリが存在するか確認してください。

```bash
ls .github/skills/
```

Copilot CLI の場合はプロジェクトディレクトリ内で起動しているか確認してください。

```bash
cd <project-root>
copilot
/skills list
```

---

## 補足：ファイル構成の説明

```
.vscode/
├── extensions.json          # 推奨拡張機能（変更不可）
├── settings.json            # チーム共通設定（変更不可）
├── mcp.json                 # MCP サーバー設定 - VSCode 用（変更不可）
└── copilot-instructions.md  # Copilot 補助指示（変更不可）

.github/
├── copilot-instructions.md  # Copilot リポジトリ指示（変更不可）
└── skills/                  # Agent Skills（変更不可）
    ├── azure-deploy/
    ├── bicep-authoring/
    └── github-actions-debug/

.copilot/
└── mcp-config.json          # MCP 設定 - Copilot CLI 用ソース（変更不可）

scripts/
├── setup.sh                 # 初回セットアップ（Mac/Linux）
└── setup.ps1                # 初回セットアップ（Windows）

.env.example                 # 環境変数テンプレート（参照用）
.env                         # 環境変数（各自で作成・gitignore 済み）
```

> 「変更不可」のファイルを変更したい場合は、チームで合意のうえ
> プルリクエストを作成してください。個人の設定は `.env` と
> VSCode ユーザー設定で完結させるのが原則です。

---

## 10. 定期メンテナンス（運用担当者向け）

このセクションは、推奨拡張機能・MCP・スキルの定期見直しを行う担当者向けです。

### 10-1. 目的

- 公式推奨の変更や更新停滞を継続的に検知する
- 差し替え候補がある場合に、根拠付きで提案する
- 見直し結果を履歴として残す

### 10-2. 使うスキル

メンテナンス用スキル: `.github/skills/tooling-maintenance/SKILL.md`

呼び出し例（VSCode / Copilot CLI 共通）:

```
/tooling-maintenance を使って月次メンテナンスを実施してください
```

### 10-3. 月次レビュー手順

1. `docs/tooling-inventory.md` の現行一覧を確認する
2. スキルを呼び出して、収集・評価・差分提案を実行する
3. 判定結果を `docs/tooling-inventory.md` の「月次メンテナンス記録」に追記する
4. 変更が必要な場合のみ PR を作成し、チームレビューで承認する

### 10-4. 判定の優先順位

1. 公式推奨の有無（最優先）
2. セキュリティ情報（脆弱性・サポート終了）
3. 更新頻度・保守状態
4. 既存運用との互換性

### 10-5. 注意点

- MVP 運用では最終判断を必ず人が行う
- 「更新が止まっている」だけで即置換せず、公式アナウンスと影響範囲を確認する
- 差し替え時はロールバック手順を PR 本文に明記する

---

*最終更新: プロジェクト開始時に代表者が日付を記入してください*
