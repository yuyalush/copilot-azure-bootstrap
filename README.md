# Copilot Azure VSCode Bootstrap— 初期セットアップガイド

> **このファイルを読むのは、プロジェクトの初期リポジトリを作成する担当者（1名）です。**
> セットアップ完了後は `README.md` を `BOOTSTRAP.md` にリネームし、
> `README.template.md` を `README.md` に昇格させてください。

---

## このリポジトリの目的

Azure アプリ開発・インフラ構築チームが **VSCode + GitHub Copilot** を
統一された環境で使えるようにするための Bootstrap リポジトリです。

チームメンバーはこのリポジトリをクローンするだけで、
以下が自動的に揃います。

- VSCode 推奨拡張機能
- チーム共通エディタ設定
- GitHub Copilot のカスタム指示とスキル
- MCP サーバー設定（VSCode / Copilot CLI 両対応）

---

## ファイル構成

```
copilot-azure-bootstrap/
│
├── README.md                          ← 今読んでいるファイル（初期作業後にリネーム）
├── README.template.md                 ← プロジェクト用 README 雛形（初期作業後に昇格）
│
├── .vscode/
│   ├── extensions.json                ← 推奨拡張機能リスト
│   ├── settings.json                  ← チーム共通エディタ設定
│   ├── mcp.json                       ← VSCode 用 MCP サーバー設定
│   └── copilot-instructions.md        ← VSCode Copilot 補助指示（ローカル）
│
├── .github/
│   ├── copilot-instructions.md        ← Copilot リポジトリ指示（CLI・クラウドエージェント共通）
│   └── skills/
│       ├── azure-deploy/
│       │   └── SKILL.md               ← Azure デプロイ手順スキル
│       ├── bicep-authoring/
│       │   └── SKILL.md               ← Bicep 記述規約スキル
│       ├── tooling-maintenance/
│       │   └── SKILL.md               ← 推奨拡張機能・MCP・スキルの定期メンテナンス
│       └── github-actions-debug/
│           └── SKILL.md               ← GitHub Actions デバッグスキル
│
├── .copilot/
│   └── mcp-config.json                ← Copilot CLI 用 MCP 設定（setup スクリプトが ~/.copilot/ へコピー）
│
├── scripts/
│   ├── setup.ps1                      ← Windows 用初回セットアップスクリプト
│   └── setup.sh                       ← Mac/Linux 用初回セットアップスクリプト
│
├── docs/
│   ├── onboarding.md                  ← メンバー向けオンボーディングガイド
│   └── tooling-inventory.md           ← 導入コンポーネント一覧・月次メンテナンス記録
│
├── .env.example                       ← 環境変数テンプレート
└── .gitignore                         ← .env などを除外
```

### 各ファイルの役割早見表

| ファイル | 対象 | 用途 |
|---|---|---|
| `.vscode/extensions.json` | VSCode | クローン時に推奨拡張機能を自動提示 |
| `.vscode/settings.json` | VSCode | フォーマット・Copilot の共通設定 |
| `.vscode/mcp.json` | VSCode | Copilot Agent モードの MCP サーバー |
| `.github/copilot-instructions.md` | Copilot 全般 | 技術スタック・命名規則・コーディング規約 |
| `.github/skills/*/SKILL.md` | VSCode・Copilot CLI | タスク特化のスキル（自動ロード） |
| `.copilot/mcp-config.json` | Copilot CLI | CLI 側の MCP サーバー設定のソース |
| `scripts/setup.*` | 全メンバー | 初回のみ実行する環境構築スクリプト |
| `docs/onboarding.md` | 全メンバー | クローン後の手順書 |
| `docs/tooling-inventory.md` | 運用担当者 | 導入要素の棚卸し・定期メンテナンス記録 |

---

## 初期作業担当者の手順

> ⏱ 所要時間の目安：30〜60 分

### ステップ 1 — このリポジトリをクローン

```bash
git clone https://github.com/<org>/copilot-azure-bootstrap.git
cd copilot-azure-bootstrap
```

---

### ステップ 2 — プロジェクト情報をカスタマイズ

以下のファイルをプロジェクトに合わせて編集してください。

#### `.github/copilot-instructions.md`

```
# 編集が必要な箇所
- 技術スタック（使用言語・フレームワーク）
- Azure リソース命名規則のプレフィックス
- プロジェクト固有のコーディング規約
```

#### `.github/skills/` 配下の各 `SKILL.md`

```
- デプロイ先のリソースグループ名・環境名
- プロジェクト固有のデプロイコマンドやオプション
```

#### `docs/onboarding.md`

```
- リポジトリの URL
- Slack チャンネル名
- 管理者の連絡先
- Azure サブスクリプション情報
```

#### `README.template.md`

```
- プロジェクト名・概要
- アーキテクチャ図（任意）
- 環境一覧
```

---

### ステップ 3 — セットアップスクリプトを自分自身で実行して動作確認

**Windows**
```powershell
Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
.\scripts\setup.ps1
```

**Mac / Linux**
```bash
chmod +x ./scripts/setup.sh
./scripts/setup.sh
```

エラーが出ないことを確認してください。

---

### ステップ 4 — `docs/onboarding.md` を実際に通しで試す

他のメンバーが手順通りに進められるか確認します。
特に以下の点を確認してください。

- [ ] MCP サーバーが 3 つ Running になる
- [ ] Copilot Chat（Agent モード）でスキルが `/skills list` に表示される
- [ ] `az login --use-device-code` で Azure にログインできる

---

### ステップ 5 — 新規リポジトリを作成してプッシュ

```bash
# 新規リポジトリを GitHub 上で作成済みの前提
git remote remove origin
git remote add origin https://github.com/<org>/<new-project-repo>.git

git add .
git commit -m "chore: initial project setup from bootstrap"
git branch -M main
git push -u origin main
```

---

### ステップ 6 — README をリネーム・昇格

```bash
# このファイルをリネーム
mv README.md BOOTSTRAP.md

# 雛形を README に昇格
mv README.template.md README.md

# プロジェクト情報を README.md に記入してからコミット
git add .
git commit -m "docs: promote project README"
git push
```

---

### ステップ 7 — チームへ周知

以下をチームに共有してください。

1. 新規リポジトリの URL
2. `docs/onboarding.md` を読んでセットアップするよう案内
3. GitHub Copilot ライセンスが割り当てられているか各自確認を依頼

---

## チームメンバーがこのリポジトリを含むプロジェクトをクローンしたらどうなるか

初期作業担当者がこの Bootstrap をもとに作成した **プロジェクトリポジトリ** をチームメンバーがクローンすると、以下のファイル群も一緒に取得されます。

- `.vscode/` 配下の推奨拡張機能・共通設定
- `.github/copilot-instructions.md` と `.github/skills/` 配下の共通指示・スキル
- `.copilot/mcp-config.json` の元ファイル
- `scripts/setup.sh` / `scripts/setup.ps1`
- `docs/onboarding.md`

ただし、**クローンしただけでは各自のローカル環境にはまだ反映されません。**
実際に有効になるのは、各メンバーがリポジトリを開き、必要な初期設定を実施したあとです。
作業に入る前に、必ず `docs/onboarding.md` を最初から確認し、記載された手順に沿ってセットアップしてください。

### クローン後に起こること

- VSCode で開くと、推奨拡張機能のインストール候補が表示される
- `.vscode/settings.json` のチーム共通設定がワークスペース設定として適用される
- `.github/copilot-instructions.md` と `.github/skills/` は、VSCode / Copilot CLI / クラウドエージェントで参照される前提のリポジトリ内ファイルとして利用可能になる
- `scripts/setup.*` を実行すると、MCP サーバー関連パッケージの導入や `~/.copilot/mcp-config.json` への同期など、各自のローカル環境への反映が行われる

### 各メンバーに個人で実施してもらうこと

以下は、初期作業担当者ではなく **各メンバーが自分の端末で実施する作業** です。

1. プロジェクトリポジトリをクローンする
2. `docs/onboarding.md` を読み、OS に応じて `scripts/setup.sh` または `scripts/setup.ps1` を実行する
3. VSCode でリポジトリを開き、推奨拡張機能をインストールする
4. GitHub アカウントで VSCode と Copilot CLI にサインインする
5. `az login --use-device-code` で Azure にログインする
6. 必要に応じて `.env` を作成・編集する

### 個人ごとに調整してよいもの

チームで共通化する設定と、各自で調整してよい設定は分けて案内することを推奨します。

- フォントサイズ、テーマ、キーバインドなどは VSCode のユーザー設定で調整する
- Copilot CLI を個人最適化したい場合は、リポジトリ配布設定とは別に各自のホームディレクトリ配下の設定を見直す
- チーム共通設定で困る場合は、直接リポジトリ内ファイルを書き換えるのではなく、まず運用ルールを確認する

README には概要だけを書き、実際に各メンバーが実施する具体的な手順は `docs/onboarding.md` に集約しておくと、初期担当者向けの説明とメンバー向けの説明を分離しやすくなります。

---

## 注意事項

- `.vscode/settings.json` はチーム共通設定です。個人的な好みの設定は追加しないでください。
- `.env` は `.gitignore` に含まれています。絶対にコミットしないでください。
- このリポジトリは2026年4月13日までの情報を元に作成しました。GitHub CopilotやAzureの公式な機能拡張などは非常に変化が早いため更新はなるべく作者として取り組みますが、フォローが漏れる可能性があります。もし、スキルやMCPの設定など何か変更を加えたほうがよいことにお気付きの場合は、IssueやPRでお知らせください。

---

## Tips

このリポジトリは、チーム開発時に各メンバーができるだけ同じツール・同じ前提で作業できるようにすることを主眼にしています。ただし、これは個人ごとの差異を否定するものではありません。実運用では、**どこまでをチーム共通化し、どこからを個人に委ねるか** を先に決めてから Bootstrap の内容を調整することを推奨します。

特に GitHub Copilot まわりは、利用する場所ごとに役割を分けて考えると整理しやすくなります。

- **Copilot CLI**: 各開発者のローカル端末で使うため、個人の好みやローカル環境差分の影響を受けやすい
- **VSCode の Copilot Chat / Agent**: チームで共通化したエディタ設定・拡張機能・ワークスペース設定の影響を強く受ける
- **GitHub 上のクラウドエージェント**: リポジトリ内の指示やスキルに沿って統一的に動かしたい用途に向いている

そのため、Bootstrap 準備時と初期設定スクリプトの設計では、**どの設定をどこまで配布するか** を明確にしてください。現在のこのリポジトリは、個人差をできるだけ減らす方向で構成されています。もし運用方針として、たとえば **「GitHub Copilot CLI は個人向け」「VSCode はチーム共通」「クラウドエージェントは強く統一」** のように分けたい場合は、設定内容と同期方法を見直してください。

### 見直しの観点

- リポジトリ全体で必ず守らせたい内容は `.github/copilot-instructions.md` に寄せる
- VSCode のみで有効にしたい補助的な指示は `.vscode/copilot-instructions.md` に限定する
- 個人ごとに差が出てもよい内容を `scripts/setup.sh` / `scripts/setup.ps1` で一律配布しない
- Copilot CLI 用の `.copilot/mcp-config.json` をそのまま `~/.copilot/` へ同期する運用が適切かを確認する
- `docs/onboarding.md` に「共通設定」と「各自で調整してよい設定」を分けて記載する

### 変更箇所の例

- `.github/copilot-instructions.md`
	- クラウドエージェントと CLI の両方で守らせたい内容だけを残し、個人の文体や応答スタイルの希望は入れない
- `.vscode/copilot-instructions.md`
	- VSCode 上の補助指示だけを書く
	- 例: 既存コードのインデントに合わせる、ワークスペース内の命名規則に従う
- `.vscode/settings.json`
	- チームで統一したい拡張機能連携やエディタ設定だけを残す
	- 個人のテーマやキーバインドに近いものは含めない
- `.copilot/mcp-config.json`
	- チームで必須の MCP サーバーだけを定義する
	- 個人専用サーバーまで含める場合は、テンプレート化して各自で追記させる運用も検討する
- `scripts/setup.sh` / `scripts/setup.ps1`
	- 一律コピーではなく、既存の個人設定がある場合は確認プロンプトを出す
	- 共通設定のみ自動反映し、個人設定サンプルは別ファイルとして配布する

### 運用方針の例

- **強く統一したい場合**
	- `.github/copilot-instructions.md` と `.copilot/mcp-config.json` を中心に管理し、セットアップスクリプトで自動反映する
- **CLI は個人最適、VSCode とクラウドエージェントは統一したい場合**
	- Copilot CLI 用設定はサンプル配布のみに留める
	- VSCode とクラウドエージェント向けの指示はリポジトリ側に集約する
- **個人差を許容しつつ最低限だけ合わせたい場合**
	- 必須項目だけをこのリポジトリで提供し、任意設定は `docs/onboarding.md` に追記手順として分離する

チームごとの方針が曖昧なまま Bootstrap を配布すると、あとから「CLI だけ使いづらい」「クラウドエージェントには強制したいがローカルでは不要」といったズレが出やすくなります。最初に役割分担を決めてから、設定ファイルとセットアップスクリプトの責務を整理してください。
