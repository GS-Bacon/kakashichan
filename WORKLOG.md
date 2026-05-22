# WORKLOG — kakashichan 作業ログ

## 記入ルール（このセクションは常に先頭に固定）
- このファイル1つに追記する運用。`git push` ごとに1セクションを追加する。
- 新しいエントリは、この「記入ルール」セクションの**直下＝先頭**に追加する（逆時系列・最新が上）。
- 各エントリの書式：
  - 見出し: `## YYYY-MM-DD HH:MM (ブランチ名)`
  - **変更概要**: 何を・なぜ
  - **主な変更ファイル**: 箇条書き
  - **コミット**: コミットハッシュ（push 後に追記してよい）
  - **次のTODO**: あれば

---

## 2026-05-22 (main) — 設定の許可ブロック追記
- **変更概要**: 初回 push 後、ハーネスが `.claude/settings.json` に自動追加した permissions（`git add` / `git commit -m` の allow）を取り込み、コミットした。フックの動作確認（deny/allow）も完了済み。
- **主な変更ファイル**:
  - `.claude/settings.json` — `permissions.allow` 追加
  - `WORKLOG.md` — 本セクション追加＋前エントリのコミットハッシュ追記
- **コミット**: （push 後に追記）
- **次のTODO**: kakashichan 本体の設計に着手。

## 2026-05-22 (main)
- **変更概要**: プロジェクト立ち上げにあたり、Claude の作業ルールを恒久化。ルールを CLAUDE.md に明文化し、作業ログ運用（本ファイル）と、push 前に WORKLOG.md 更新を強制する PreToolUse フックを導入した。
- **主な変更ファイル**:
  - `CLAUDE.md` — 作業ルール7項目
  - `WORKLOG.md` — 本ファイル（記入ルール＋初回エントリ）
  - `.claude/settings.json` — PreToolUse フック登録（`git push` 時）
  - `.claude/hooks/check-worklog.ps1` — push 前の WORKLOG.md 更新チェック（jq 非依存）
- **コミット**: 9321cdf
- **次のTODO**: 実際の kakashichan プロジェクト本体の設計・実装に着手する。
