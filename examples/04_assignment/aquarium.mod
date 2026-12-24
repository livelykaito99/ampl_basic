# 水族館ボランティアの担当決め: 希望度の合計を最大にする
set PERSON;
set JOB;
set NG within {PERSON, JOB};           # 担当できない組

param need {JOB} integer >= 0;         # 仕事ごとの必要人数
param like {PERSON, JOB} >= 0;         # 希望度（大きいほど希望）

# 集合の差 diff を使い、NG の組には変数そのものを作らない
set OK := {PERSON, JOB} diff NG;

var Assign {OK} binary;

maximize Happiness: sum {(p,j) in OK} like[p,j] * Assign[p,j];

subject to OneJob {p in PERSON}:
    sum {(p,j) in OK} Assign[p,j] = 1;

subject to Staff {j in JOB}:
    sum {(p,j) in OK} Assign[p,j] = need[j];
