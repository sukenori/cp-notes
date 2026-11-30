include "template.nim"
let
  N, K = int.input
  S = string.input.mapIt(if it == 'o': true else: false)
var
  r = Seq[N: false]
  a = 0
for i in 0 ..< N:
  if S[i]:
    if not r[i mod K]:
      a += 1
      r[i mod K] = true
  else:
    if r[i mod K]:
      r[i mod K] = false
echo a
