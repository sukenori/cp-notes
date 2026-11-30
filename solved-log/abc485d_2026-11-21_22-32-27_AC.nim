include "template.nim"
let
  N = int.input
  S = string.input
var A, B, C = false
var l: int
for i in 0 ..< N:
  if S[i] == 'A':
    A = true
  if S[i] == 'B':
    B = true
  if S[i] == 'C':
    C = true
  if A and B and C:
    l = min(N - 1, i + 1)
    break
A = false
B = false
C = false
var r: int
for i in (N - 1 .. 0, 1):
  if S[i] == 'A':
    A = true
  if S[i] == 'B':
    B = true
  if S[i] == 'C':
    C = true
  if A and B and C:
    r = max(0, i - 1)
    break
dump l
dump r
var
  a = S.mapIt(if it == 'A': 1 else: 0).cumsummed
  b = S.mapIt(if it == 'B': 1 else: 0).cumsummed
  c = S.mapIt(if it == 'C': 1 else: 0).cumsummed
var
  ans = 0
  R = l
for L in l .. r:
  while R < N - 1 and R <= r and
      not (
        a[R] - (if L == 0: 0 else: a[L - 1]) > 0 and
        b[R] - (if L == 0: 0 else: b[L - 1]) > 0 and
        c[R] - (if L == 0: 0 else: c[L - 1]) > 0
      )
  :
    R += 1
  ans += r - R + 1
echo ans
