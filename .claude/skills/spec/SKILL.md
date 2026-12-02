---
name: spec
description: 確定した intent から spec.md を作る（設計の段階）。intent の確定を合図に実行する。
disable-model-invocation: true
argument-hint: <intent のフォルダー名。例 15-compose-invoice>
---

intent/$ARGUMENTS/intent.md を読み、既存のコードに組み込むための要件と設計の spec を作る。

- `.claude/skills/` の社内ルール（ブランド・セキュリティ・コンプライアンス・UX）をすべて適用し、spec がそれに従うようにする。使った Skill の名前と版を spec の冒頭に書く。
- 今あるコードと CLAUDE.md を読み、既存の作りに合わせる。
- 形は `intent/_templates/spec.md` に従い、intent/$ARGUMENTS/spec.md として書く。開発者がそのまま plan を作れるところまで書き切る。
- intent の未決の論点は、すべて受け入れ条件で答えるか、懸念として次へ持ち越す。
- 懸念ははっきり書く。特に、方針どうしがぶつかって両方は満たせない点。決めきれないことは決めず、Claude の提案を添えて懸念の表に載せる。
- 書き終えたら、各 Skill の「spec を書くときの確認」を満たしているかを確かめる。
- 書き終えたらコミットする前に止まり、担当者（PO）に確定をもらう。OK が出たら PBI のブランチ `pbi/$ARGUMENTS` に「spec 確定」としてコミットする。PR はまだ出さない。
