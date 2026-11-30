include "template.nim"
let
  N = int.input
  C = Seq[N: int.input]
var
  l = 0
  c = 0
  f = false
  a = Seq[N: int]
for i in 0 ..< N:
  if not f and C[i] == C[0]:
    a[i] = int.inf
    continue
  else:
    f = true
  if C[i] == l:
    c += 1
  else:
    l = C[i]
    c = 1
  a[i] = c
l = 0
c = 0
f = false
for i in (N - 1 .. 0, 1):
  if not f and C[i] == C[^1]:
    continue
  else:
    f = true
  if C[i] == l:
    c += 1
  else:
    l = C[i]
    c = 1
  a[i].chMin(c)
echo a.join(" ")
