# キャンドル工房の生産計画（データを直接書いた最小の例）
var circle >= 0;    # 丸型の個数
var flower >= 0;    # 花型の個数

maximize Profit: 80 * circle + 100 * flower;

subject to Wax:   60 * circle + 50 * flower <= 6000;   # ワックス [g]
subject to Labor:  3 * circle +  5 * flower <=  450;   # 作業時間 [分]
