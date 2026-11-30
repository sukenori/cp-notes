include "template.nim"
let N, M = int.input
var
  f = Seq[N: 0]
  s = Seq[N: seq[int]]
loop M:
  let A, B = int.input - 1
  f[A] += 1
  s[A].add(B)
import atcoder/segtree
type S = (int, int)
proc op(a, b: S): S =
  min(a, b)

proc e(): S =
  (int.inf, int.inf)

var t = initSegTree[S](N, op, e)
for A in 0 ..< N:
  t[A] = (-f[A], A)
for i in 0 ..< N:
  t[i] = (0, i)
  for si in s[i]:
    f[si] += 1
    t[si] = (-f[si], si)
  echo t[0 ..< N][1] + 1
  t[i] = (-f[i], i)
  for si in s[i]:
    f[si] -= 1
    t[si] = (-f[si], si)
