# 02 のキャンドル工房を一般化したモデル
set ITEM;
set RES;                         # 資源

param profit {ITEM};
param use    {RES, ITEM} >= 0;   # 1 個あたりの資源使用量
param avail  {RES} >= 0;         # 資源の上限

var Make {ITEM} >= 0;

maximize Profit: sum {i in ITEM} profit[i] * Make[i];

subject to Limit {r in RES}:
    sum {i in ITEM} use[r,i] * Make[i] <= avail[r];
