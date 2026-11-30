include "template.nim"
let N = int.input
var L, P = Seq[N: int]
(L, P).input
if L[^1] > N:
  echo -1
  quit()
var dp = Seq[N, N + 1: int.inf]
dp[0][0] = 0
for i in 1 ..< N:
  for j in 0 .. N:
    if L[i - 1] <= j and dp[i][j] > dp[i - 1][j - 1] + P[i - 1]:
      dp[i][j] = dp[i - 1][j - 1] + P[i - 1]
    else:
      dp[i][j] = dp[i - 1][j]
let a = dp[^1][L[^1] - 1 .. N].min
echo if a < int.inf:
  a + P[^1]
else:
  -1
