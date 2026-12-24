# AMPL 基礎教材

数理最適化のモデリング言語 **AMPL** を、短いサンプルを動かしながら学ぶ日本語の入門教材です。
変数・目的関数・制約条件という言葉を聞いたことがあれば読めます。AMPL の経験は要りません。

## 内容

解説は [docs/guide.md](docs/guide.md) にまとめてあります。

| 章 | 学ぶこと | 題材 | コード |
|---|---|---|---|
| 1 | `param` `set` `for` `if` `repeat` | 天気と貯金 | [01_language](examples/01_language) |
| 2 | 変数・目的関数・制約、`solve` | キャンドル工房の生産計画 | [02_first_lp](examples/02_first_lp) |
| 3 | モデルとデータの分離、`sum`、`expand` | スムージーの配合 | [03_sets_and_data](examples/03_sets_and_data) |
| 4 | 2 次元の集合、`within` `diff` | 水族館ボランティアの担当決め | [04_assignment](examples/04_assignment) |
| 5 | 0/1 変数、論理条件、連続緩和 | Wi-Fi の設置場所 | [05_binary](examples/05_binary) |
| 6 | くり返し求解、潜在価格、CSV 出力 | 作業時間を変える実験 | [06_scripting](examples/06_scripting) |
| 7 | 非線形計画、初期点 | 荷物の受取所 | [07_nonlinear](examples/07_nonlinear) |
| 8 | エラーと「解なし」の調べ方 | よくある失敗 | [08_debugging](examples/08_debugging) |

読み終えたら[練習問題](exercises/README.md)（解答例つき）へ進んでください。

## 準備

1. [AMPL の公式サイト](https://ampl.com/)から AMPL を入手し、ライセンスを設定する
2. ソルバーの **HiGHS**（1〜6 章、8 章）と **Ipopt**（7 章）を使えるようにする
3. ターミナルで `ampl` が起動することを確かめる

## 動かし方

`.run` は同じフォルダの `.mod` と `.dat` を読むので、**そのフォルダに移動してから**実行します。

```bash
cd examples/02_first_lp
ampl candle.run
```

全サンプルをまとめて確かめるには、macOS / Linux で `./check.sh` を実行します。
動作確認は AMPL 20260809、HiGHS 1.15.1、Ipopt 3.12.13（macOS）で行いました。

## この教材について

- 学習者が個人で作った非公式の教材です。AMPL の開発元や教育機関とは関係ありません。
- 例題、データ、解説はこの教材のために用意したものです。数値はすべて架空です。
- 誤りを見つけたら Issue で教えてください。

## もっと学ぶには

- [AMPL 公式サイト](https://ampl.com/)
- [AMPL Documentation](https://dev.ampl.com/)
# ampl-basic
# ampl_basic
