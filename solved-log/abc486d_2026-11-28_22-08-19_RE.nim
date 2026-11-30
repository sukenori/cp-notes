include "template.nim"
let N = int.input
var L, P = Seq[N: int]
(L, P).input
var dp = Seq[N, L[^1]: int.inf]
dp[0][0] = 0
for i in 1 ..< N:
  for j in 0 ..< L[^1]:
    if L[i - 1] <= j and dp[i][j] > dp[i - 1][j - 1] + P[i - 1]:
      dp[i][j] = dp[i - 1][j - 1] + P[i - 1]
    else:
      dp[i][j] = dp[i - 1][j]
echo if dp[^1][^1] < int.inf:
  dp[^1][^1] + P[^1]
else:
  -1
