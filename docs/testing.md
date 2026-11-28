# 実機テスト（Mac / CrossOver、1.4.9、2026-11-28 時点）

起動の詳細は `~/games/eu5/.claude/skills/game-launch-mac/SKILL.md`。

## 前提

- user の許可を毎回得る。テスト中は user が Mac に触れない
- EU5・Steam・eu5 の取り込み処理が動いていないことを確認する

## 準備

1. `~/Documents/Paradox Interactive/Europa Universalis V/` の `playsets.json`・`continue_game.json`・`pdx_settings.json` と autosave を退避し、全セーブの SHA を取る
2. `playsets.json` にテスト用プレイセットを足して active にする（mod の path は `C:/users/crossover/Documents/Paradox Interactive/Europa Universalis V/mod/fast_unified_japan/`）。既存のプレイセットの中身は変えない
3. Orca の別端末で起動する:
   `"/Applications/CrossOver.app/Contents/SharedSupport/CrossOver/CrossOver-Hosted Application/wine" --bottle EU5 'C:\Program Files (x86)\Steam\steam.exe' -applaunch 3450310 -debug_mode`
4. `logs/debug.log` で mod が version matched になったことを確認する

## 操作

- 画面は `orca computer`（`--restore-window` が要る）
- 英数入力は Finder を前にして key code 102。コンソールは EU5 を前にして key code 50
- 「ゲームをロード」で `1337.4.1 - スウェーデン` を開く。「続きから」は使わない。上書き保存しない
- 国の切り替え: `tag JAP`（足利）、`tag HSK`（細川。実行すると北朝が残った）、`tag STC`（南朝）。北朝は `NTC`
- 状態は `run/<名前>.txt`（UTF-8 BOM、`debug_log`）に書き、`run <名前>.txt` で `logs/debug.log` に出す
- `logs/error.log` は 1MB × 5 世代で回る。見たい直後に退避する
- debug mode では mod ファイルの変更が起動中に再読み込みされる（最後は起動し直して確認する）

## 後片付け

EU5 と bottle の Steam を終了 → 3 つの json を戻す → 増えたセーブと `run/` の自作ファイルを消す → SHA 照合 → 入力を ATOK に戻す（key code 104）→ 起動に使った端末を閉じる。

## 確認済み（足利・細川・南朝の実行）

- 1 回で併合、幕府解散、タグ JAP、帝国ランク。実行者の当主と後継者は変わらない
- 非皇室が実行: 北朝が存続し御所だけ消える（約 7 週間後・約 3 か月後も存続）
- 皇室が実行: もう一方の朝廷も併合され、人物が移る
- 人物: 貴族・聖職者・市民は身分を保つ。王室身分はゲーム側でほぼ貴族になる
- 表示名は実行者の名前のまま（皇室は「日本朝廷」）

## 既知の問題

- 実行後にバニラの `common/laws/*` のエラーが毎秒約 1,000 件出続けることがある。原因未特定。イベントを選んで Esc で画面を閉じると止まる
- 「離脱」通知が大量に出る（Esc でまとめて閉じる）

## 未確認

南朝支持の氏族での実行（南朝が残る分岐）／新しい説明文とツールチップの表示／ボタン直後の全エラー（氏族・南朝）／併合後の死亡の原因／通常の新規開始／戦争中／1400 年以降の戦国の開始判定／マルチプレイ／`-debug_mode` なし
