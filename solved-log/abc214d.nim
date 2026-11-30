# abc214d Sum of Maximum Weights
# 肝: 「全ペアの経路の最大辺の総和」は寄与で分解する。辺を軽い順に足していき、その辺が最大値になるペアの数を DSU の成分サイズの積で数える
# タグ: DSU, 辺の寄与, ソート
include "template.nim"
let N = int.input
var e: seq[(int, int, int)]
loop N - 1:
  let u, v, w = int.input
  e.add((w, u - 1, v - 1))
e.sort
import atcoder/dsu
var
  d = initDSU(N)
  a = 0
for (w, u, v) in e:
  a += w * d.size(u) * d.size(v)
  d.merge(u, v)
echo a
