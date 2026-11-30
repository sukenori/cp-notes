include "template.nim"
let
  N, M = int.input
  S = Seq[N: string.input]
for i in 0 ..< N:
  if S[i].count('o') == 0:
    echo "Faucet ", i + 1
    quit()
for i in 0 ..< M:
  if S[0][i] == 'x':
    echo "Drain ", i + 1
