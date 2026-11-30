include "template.nim"
let N, M = int.input
var A = Seq[N: int.input]
loop M:
  let X, Y = int.input
  for i in 0 ..< N:
    if A[i] == X:
      A[i] = Y
echo A.sorted.join(" ")
