# 荷物の受取所をどこに置くか: 荷物数で重み付けした直線距離の合計を最小にする
set HOUSE;
param px {HOUSE};
param py {HOUSE};
param w  {HOUSE} > 0;      # 荷物の数

var X;
var Y;

minimize TotalDist:
    sum {h in HOUSE} w[h] * sqrt((X - px[h])^2 + (Y - py[h])^2);
