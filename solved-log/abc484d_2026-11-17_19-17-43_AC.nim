include "template.nim"
let
  N = int.input
  A = Seq[N: int.input]
var
  c = [(A[0], 1)].toTable
  a = 1
for i in 1 ..< N:
  if A[i] != A[i - 1]:
    a += i - c.getOrDefault(A[i])
  c.mgetOrPut(A[i]) += 1
echo a
