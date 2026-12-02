# 請求管理システム（AI-native SDLC の試行）

## 進め方
- 目的は製品ではなく、成果物の鎖・ハーネス・人の判断点を試すこと。先回りして実装しない。
- 流れ: PBI を担当する → intent.md → 確定 → spec.md → 確定 → plan.md → 確定 → 実装・テスト・デプロイ → 確定 → PR。前の成果物が確定するまで、次を作らない。
- 確定の前で必ず止まって担当者に聞く。OK が出たらその成果物をコミットする。コミットが確定の記録になる（メッセージに「intent 確定」などと書く）。
- 確定する人: intent・spec は PO、plan はエンジニア（この組織では PBI の担当者が兼ねる）。PR はコードオーナー（書いたエージェントは承認できない）。本番は PO が許可する。
- PBI は GitHub Issue（カードだけ）。番号は Issue の番号を使い、intent・spec・plan は `intent/<Issue番号>-<名前>/` に並べて置く。
- intent の本文にほかの PBI の番号を書かない（前提は能力として書く）。順番は Issue（バックログ）で決める。
- 技術だけの作業は plan.md だけを書く。
- 手順の Skill（/spec など）の引数は intent のフォルダー名だけにする（例: `/spec 15-compose-invoice`）。
- 実装が plan からずれたら、同じコミットで plan.md も直す。
- spec は `.claude/skills/` の社内ルールに従って書く。決めきれない点は決めずに懸念として残す。

## Git
- main はブランチ保護で直接の push・merge を禁止している。すべて PR で入れる。
- 基本は1つの PBI（Issue）に1つのブランチ `pbi/<Issue番号>-名前` と1つの PR。intent → spec → plan → 実装とテストの順にコミットを積む。PR は最後に1本だけ出し、`Closes #<Issue番号>` を付ける。
- PBI 以外: `harness/内容`（CLAUDE.md・Skills・hooks・CI の変更）、`tech/内容`（技術だけの作業。plan.md は `plans/内容/plan.md`）、`fix/内容`（intent の要らない小さな修正）。
- PR を出したブランチの名前を変えない（PR が閉じる）。
- push は人の OK をもらってから。merge は人がする。

## Azure
- リソースを作る・消す前、課金が発生しうる変更（プランの変更、リソースの追加）の前に、理由と概算額を示して確認をとる。

## Conventions
- C# / .NET 10、Blazor WebAssembly、Azure、IaC は Bicep。
- 文章は日本語で書く。
