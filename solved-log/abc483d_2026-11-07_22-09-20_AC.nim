include "template.nim"
let N = int.input
import atcoder/segtree
type S = int
proc op1(a, b: S): S =
  max(a, b)

proc op2(a, b: S): S =
  min(a, b)

proc e1(): S =
  -int.inf

proc e2(): S =
  int.inf

let
  A = Seq[N: int.input]
  c = A.cumsummed
var
  s1 = initSegTree[S](c, op1, e1)
  s2 = initSegTree[S](c, op2, e2)
var a = 0
let q = [s1[0 ..< N], 0, s2[0 ..< N]]
dump q
a.chMax(q.max - q.min + 1)
for i in 0 ..< N:
  let qq = [
    if i == 0:
      0
    else:
      s1[0 ..< i],
    if i == 0:
      0
    else:
      s2[0 ..< i],
    s1[i ..< N] + (-A[i] * 2),
    0,
    s2[i ..< N] + (-A[i] * 2),
  ]
  dump qq
  a.chMax(qq.max - qq.min + 1)
echo a
