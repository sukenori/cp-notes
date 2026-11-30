include "template.nim"
let N = int.input
var A, B = Seq[N: int.input].toDeque
var ra, rb: seq[int]
while A.len > 0 and B.len > 0:
  let
    a = A.popFirst
    b = B.popFirst
  if a != b:
    if B.len > 0 and a == B.peekFirst:
      rb.add(b)
      discard B.popFirst
    elif A.len > 0 and b == A.peekFirst:
      ra.add(a)
      discard A.popFirst
    else:
      ra.add(a)
      rb.add(b)
while A.len > 0:
  ra.add(A.popFirst)
while B.len > 0:
  rb.add(B.popFirst)
(ra.len == rb.len and ra.len <= 1 and ra == rb).asYesNo
