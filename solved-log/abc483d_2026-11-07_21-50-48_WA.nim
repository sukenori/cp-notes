include "template.nim"
let N = int.input
import atcoder/lazysegtree
type
  S = int
  F = int

proc op1(a, b: S): S =
  max(a, b)

proc e1(): S =
  -int.inf

proc op2(a, b: S): S =
  min(a, b)

proc e2(): S =
  int.inf

proc mapping(f: F, x: S): S =
  x + f

proc composition(f, g: F): F =
  f + g

proc id(): F =
  0

let
  A = Seq[N: int.input]
  c = A.cumsummed
var
  s1 = LazySegTree.getType(S, F, op1, e1, mapping, composition, id).init(c)
  s2 = LazySegTree.getType(S, F, op1, e1, mapping, composition, id).init(c)
var
  a1 = -int.inf
  a2 = int.inf
a1.chMax(s1[0 ..< N])
a2.chMin(s2[0 ..< N])
for i in 0 ..< N:
  var
    s1i = s1
    s2i = s2
  s1i.apply(i ..< N, -A[i] * 2)
  s2i.apply(i ..< N, -A[i] * 2)
  a1.chMax(s1i[0 ..< N])
  a2.chMin(s2i[0 ..< N])
if a1 * a2 < 0:
  echo abs(a1 - a2) + 1
else:
  echo max(abs(a1), abs(a2)) + 1
