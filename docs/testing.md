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

コミット `51ec64c` のファイルでの結果。その後、併合アクションは戦国中の分岐を足すために非戦国の経路も書き換えた（未再確認）。

- 1 回で併合、幕府解散、タグ JAP、帝国ランク。実行者の当主と後継者は変わらない
- 非皇室が実行: 北朝が存続し御所だけ消える（約 7 週間後・約 3 か月後も存続）
- 皇室が実行: もう一方の朝廷も併合され、人物が移る
- 人物: 貴族・聖職者・市民は身分を保つ。王室身分はゲーム側でほぼ貴族になる
- 表示名は実行者の名前のまま（皇室は「日本朝廷」）

## 既知の問題

- 実行後にバニラの `common/laws/*` のエラーが毎秒約 1,000 件出続けることがある。原因未特定。イベントを選んで Esc で画面を閉じると止まる
- 「離脱」通知が大量に出る（Esc でまとめて閉じる）

## 未確認

### 次のテストで最初にすること

1. 起動直後に `logs/error.log` を mod の 5 ファイル名（`fuj_annex_all_daimyo`・`fuj_start_sengoku`・`fuj_forts`）で調べる。読み込みエラーがあれば先に直す
2. 確認済みだった 3 経路（足利・細川・南朝）を再確認する
3. 併合ボタンのツールチップを撮り、変数の設定・削除の行が並んでいないかを見る

### 戦国開始ボタンと戦国中の併合（実装のみ、一度も起動していない）。この順で確かめる

- `end_situation` に outcome を指定した時に `on_ended` が走るか。条件が偽の outcome を渡せるか
- 戦国の開始は trigger の照会だけで判断せず、開始イベントか局面の表示でも見る（前回は active の照会が一度も出ず区別できなかった）

1. コンソールの `run` で `activate_situation = situation:sengoku` だけを実行: `can_start` が偽でも始まるか（バニラの使用例からの推定で未証明）、開始処理（開始イベント、足利のタグ、土地を持つ氏族の数）、すぐ終了しないか、エラー
2. ボタンで同じことを確認。戦国中と終了後に押せないか
3. 戦国中の併合を足利・氏族・南朝で実行: 終了イベントと建国が各 1 回か、JAP が実行者か、幕府の消滅と戦国の終了、残した朝廷の存続、進行中の戦争、政府改革（大名が残らないか）
4. 南北朝との同時進行を数か月
5. 戦国でない時の併合（分岐追加後の再確認）

### 防衛建造物（実装のみ、未起動）

- 併合後もロケーションの `fuj_acquired` が残り、イベント `fuj_forts.1` が出るか。選択肢ごとに種類別の件数の前後。どの場合も印が消えるか
- 建物型の実行者: 自分の山城が防御柵になり、印が付かないか（細川は山城 7）
- 「併合前からの土地は変わらない」は、戦国中に土地持ちの国で実行して確かめる（戦国でない時の足利は得る土地がなくイベントが出ず、氏族には元の施設がない）

### Workshop 公開前（テストと同じ回で）

- 説明文の記述どおりに動くか確かめ、違えば `workshop/spec/` の 11 ファイルを直す（英語と日本語は手で、他 9 言語は `workshop/make_spec_translations.py` を直して再生成）
- 北朝が統一する向き（南朝の天皇・後継者を含む人物が生存して移るか、北朝の当主・後継者と摂政が保たれるか）
- 説明文は Steam の言語ごとの欄に登録する。順番: english, german, spanish, french, japanese, korean, polish, braz_por, russian, turkish, simp_chinese
- スクリーンショット（等倍、`-debug_mode` の表示とコンソールを写さない）: 幕府画面の 2 ボタン、説明ツールチップ、実行前後の日本の地図、戦国開始の画面

### その他

南朝支持の氏族での実行（南朝が残る分岐）／新しい説明文とツールチップの表示／ボタン直後の全エラー（氏族・南朝）／併合後の死亡の原因／通常の新規開始／戦争中／1400 年以降の戦国の開始判定／マルチプレイ／`-debug_mode` なし
