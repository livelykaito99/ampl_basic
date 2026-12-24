# Wi-Fi アクセスポイント(AP)の設置: 全教室をカバーする最小費用の置き方
set SPOT;                      # 設置候補の場所
set ROOM;                      # 教室
set COVER {SPOT} within ROOM;  # その場所から電波が届く教室

param price {SPOT} > 0;        # 設置費 [万円]

var Open {SPOT} binary;        # 設置するなら 1

minimize Cost: sum {s in SPOT} price[s] * Open[s];

subject to Reach {r in ROOM}:
    sum {s in SPOT: r in COVER[s]} Open[s] >= 1;

# 論理条件の例: hall に置くなら、中継用に stairs にも置く
subject to Relay: Open["hall"] <= Open["stairs"];
