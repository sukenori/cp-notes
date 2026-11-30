include "template.nim"
let N, M = int.input
var
  v = Seq[N: 0]
  d = Seq[N: seq[int]]
loop M:
  let A, B = int.input - 1
  v[A] += 1
  d[A].add(B)
for i in 0 ..< N:
  var a = v
  for di in d[i]:
    a[di] += 1
  echo a.maxIndex + 1
