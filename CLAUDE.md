# 請求管理システム（AI-native SDLC の試行）

## 進め方
- 目的は製品ではなく、成果物の鎖・ハーネス・人の判断点を試すこと。先回りして実装しない。
- 鎖: intent.md → spec.md → plan.md → 差分＋テスト → PR。前の成果物が承認されるまで、次を作らない。
- PBI は GitHub Issue（カードだけ）。番号は Issue の番号を使い、intent・spec・plan は `intent/<Issue番号>-<名前>/` に並べて置く。
- intent の本文にほかの PBI の番号を書かない（前提は能力として書く）。順番は Issue（バックログ）で決める。
- 技術だけの作業は plan.md だけを書く。
- 承認する人: intent・spec は PO、plan はエンジニア、PR はコードオーナー、本番は PO。承認の前で必ず止まって聞く。
- 実装が plan からずれたら、同じコミットで plan.md も直す。
- spec は `.claude/skills/` の社内ルールに従って書く。決めきれない点は決めずに懸念として残す。

## Git
- 1つの作業に1つのブランチを切り、PR で main に入れる。main はブランチ保護で直接の push・merge を禁止している。
- ブランチは判断点ごとに分ける。merge がその承認の記録になる。
  - `intent/<Issue番号>-名前`: intent.md（PO の確定）
  - `spec/<Issue番号>-名前`: spec.md（PO の承認）
  - `feat/<Issue番号>-名前`: 承認済みの plan.md を最初にコミットし、続けて実装とテスト（コードオーナーの承認）
  - `harness/内容`: CLAUDE.md・Skills・hooks・CI の変更
  - `tech/内容`: 技術だけの作業。plan.md は `plans/内容/plan.md` に置く
  - `fix/内容`: intent の要らない小さな修正
- PR は Issue に `Refs #番号` でつなぐ。Issue は feat の PR の merge で閉じる。
- PR を出したブランチの名前を変えない（PR が閉じる）。
- push は人の OK をもらってから。merge は人がする。

## Azure
- リソースを作る・消す前、課金が発生しうる変更（プランの変更、リソースの追加）の前に、理由と概算額を示して確認をとる。

## Conventions
- C# / .NET 10、Blazor WebAssembly、Azure、IaC は Bicep。
- 文章は日本語で書く。
