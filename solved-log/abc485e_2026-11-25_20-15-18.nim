include "template.nim"
import atcoder/extra/structure/sorted_set_map
let N, M = int.input
var g = Seq[N: seq[(int, int)]]
loop M:
  let U, V, C = int.input - 1
  g[U].add((V, C))
var
  q = [(0, -1, 0)].toDeque
  d = Seq[N: seq[(int, int)]]
while q.len > 0:
  let (U, c, D) = q.popFirst
  for (V, C) in g[U]:
    if C != c and (d[V].len == 0 or (d[V].len == 1 and d[V][0][0] != C)):
      d[V].add((C, D + 1))
      q.addLast((V, C, D + 1))
echo if d[^1].len == 2:
  min(d[^1][0][1], d[^1][1][1])
elif d[^1].len == 1:
  d[^1][0][1]
else:
  -1
