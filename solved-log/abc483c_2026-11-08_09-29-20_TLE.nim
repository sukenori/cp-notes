include "template.nim"
let N, M = int.input
var
  f = Seq[N: 0]
  s = Seq[N: seq[int]]
  v = Seq[M + 1: HashSet[int]]
for i in 0 ..< N:
  v[0].incl(i)
loop M:
  let A, B = int.input - 1
  v[f[A]].excl(A)
  f[A] += 1
  v[f[A]].incl(A)
  s[A].add(B)
for i in 0 ..< N:
  var
    r = f
    vi = v
  r[i] = 0
  for si in s[i]:
    vi[r[si]].excl(si)
    r[si] += 1
    vi[r[si]].incl(si)
  echo vi[r.max].toSeq.min + 1
