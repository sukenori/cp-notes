include "template.nim"
let
  N = int.input
  S, T = Seq[N: int.input]
  s = T.minIndex
var
  t = T[s]
  a = Seq[N: int]
a[s] = T[s]
for d in 1 ..< N:
  if T[(s + d) mod N] < t + S[(s + d - 1) mod N]:
    a[(s + d) mod N] = T[(s + d) mod N]
    t = T[(s + d) mod N]
  else:
    a[(s + d) mod N] = t + S[(s + d - 1) mod N]
    t += S[(s + d - 1) mod N]
echo a.join("\n")
