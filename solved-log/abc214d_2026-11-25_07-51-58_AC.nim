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
