# fast unified Japan（EU5 mod）

予算 4096 バイト（`sh tools/audit-claude-md.sh` で確認。変更は明示 diff で）。詳細は `docs/` に置き、ここには書き足さない。

## これは何か

Workshop `3601932088` を EU5 1.4.9 向けに改訂した mod。

- 本体: `in_game/common/generic_actions/` の `fuj_annex_all_daimyo.txt` と `fuj_start_sengoku.txt`
- 翻訳: `main_menu/localization/<11言語>/`
- ゲームへは `~/Documents/Paradox Interactive/Europa Universalis V/mod/fast_unified_japan`（このrepoへのリンク）

- Workshop 公開: `sh tools/build-release.sh` が作る `../_release/fast_unified_japan` だけを上げる（repo 直下は上げない）。説明文と画像は `workshop/`。版表記 `1.4`、対応 `1.4.*`

## 決定済みの仕様

**変更や実装の前に `docs/spec.md` を全部読む**（変える時は user に確認）。要点: 方針はゲーム本来の扱いに沿う。UI はゲームや他の mod に影響しない範囲（`.gui` なし）。併合される国の生存キャラクターは身分を変えず実行者へ移す。建物は原則ゲームの併合処理に任せる。AI は使わない。

## 作業ルール

- バニラのファイルは上書きしない。追加は `fuj_` 接頭辞のファイル
- mod 内のコメントは英語
- effect・trigger・識別子は記憶で書かず、現行版のバニラと script docs で確認する（原作の `change_country_tag` は存在しなかった）
- 翻訳の用語は公式訳を使う: `~/games/eu5/site-rust/.generated-master/site.sqlite` の `loc_values`（読み取り専用）。表記が割れる語は DB 全体の出現数でなく、概念名・効果文・同じ意味の UI 表示で決める。各 yml の BOM と改行コードは保つ
- 原作の翻訳やキーは参考にしない（使わないキーは残さない）
- txt と yml は UTF-8 BOM 付き
- 「未確認」と「実機確認済み」を分けて報告する
- commit は user の承認後。`.gitignore` の既存差分と `.mcp.json` は mod の commit に含めない

## ゲームでの確認

起動は毎回 user の許可を得てから。手順・後片付け・確認済み事項は **`docs/testing.md` を先に全部読む**。`~/games/eu5` の作業とゲームを共用していて、`Initial playset` は変えない。

## パス

- ゲーム: `~/Library/Application Support/CrossOver/Bottles/EU5/drive_c/Program Files (x86)/Steam/steamapps/common/Europa Universalis V/game`
- script docs（`effects.log` 等）: この Mac に無ければ `ssh winpc` の `Documents/Paradox Interactive/Europa Universalis V/docs/`（版と日付を確認）
