# スムージーの配合: 栄養の下限を守りながら材料費を最小にする
set FOOD;                              # 材料
set NUTR;                              # 栄養素

param cost   {FOOD} >= 0;              # 100 g あたりの価格 [円]
param amount {FOOD, NUTR} >= 0;        # 100 g あたりの栄養量
param need   {NUTR} >= 0;              # 栄養量の下限
param total  > 0;                      # 出来上がり量 [100 g]
param share  > 0, <= 1;                # 1 つの材料が占めてよい割合

var Use {f in FOOD} >= 0, <= share * total;   # 使用量 [100 g]

minimize Cost: sum {f in FOOD} cost[f] * Use[f];

subject to Nutrition {n in NUTR}:
    sum {f in FOOD} amount[f,n] * Use[f] >= need[n];

subject to Volume:
    sum {f in FOOD} Use[f] = total;
