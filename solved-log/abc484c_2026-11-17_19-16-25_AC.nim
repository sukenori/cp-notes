include "template.nim"
let N = int.input
var A, B = Seq[N: int.input].toDeque
while A.len > 0 and A.peekFirst == B.peekFirst:
  discard A.popFirst
  discard B.popFirst
while A.len > 0 and A.peekLast == B.peekLast:
  discard A.popLast
  discard B.popLast
(A.len == 0 or A.toSeq.rotatedLeft(1) == B.toSeq or A.toSeq.rotatedLeft(-1) == B.toSeq).asYesNo
