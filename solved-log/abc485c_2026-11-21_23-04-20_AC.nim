include "template.nim"
let
  N = int.input
  C = Seq[N: int.input]
var
  L, R = Seq[N: int]
  f = false
  l = 0
  c = 1
for i in 0 ..< N:
  if not f and C[i] == C[0]:
    L[i] = int.inf
  else:
    f = true
    if C[i] == l:
      c += 1
    else:
      c = 1
      l = C[i]
    L[i] = c
f = false
l = 0
c = 1
for i in (N - 1 .. 0, 1):
  if not f and C[i] == C[^1]:
    R[i] = int.inf
  else:
    f = true
    if C[i] == l:
      c += 1
    else:
      c = 1
      l = C[i]
    R[i] = c
echo (0 ..< N).mapIt(min(L[it], R[it])).join(" ")
