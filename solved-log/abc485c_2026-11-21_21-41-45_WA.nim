include "template.nim"
let
  N = int.input
  C = Seq[N: int.input]
var
  l = 0
  c = 0
  a = Seq[N: int]
for i in 0 ..< N:
  if C[i] == l:
    c += 1
  else:
    l = C[i]
    c = 1
  a[i] = c
dump a
l = 0
c = 0
for i in (N - 1 .. 0, 1):
  if C[i] == l:
    c += 1
  else:
    l = C[i]
    c = 1
  if C[i] != C[^1]:
    if C[i] == C[0]:
      a[i] = c
    else:
      a[i].chMin(c)
echo a.join(" ")
