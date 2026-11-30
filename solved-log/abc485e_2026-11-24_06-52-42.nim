include "template.nim"
let N, M = int.input
var
  g = Seq[N: seq[(int, int)]]
  a: Table[(int, int), int]
loop M:
  let U, V, C = int.input - 1
  g[U].add((V, C))
  a[(V, C)] = int.inf
var q = [(0, 0, -1)].toHeapQueue
while q.len > 0:
  let (d, U, C) = q.pop
  for (V, c) in g[U]:
    if c != C and a[(V, c)] > d + 1:
      a[(V, c)] = d + 1
      q.push((d + 1, V, c))
let ans = (0 ..< M).mapIt(
  if a.haskey((N - 1, it)):
    a[(N - 1, it)]
  else:
    int.inf
).min
echo if ans < int.inf: ans else: -1
