「N以下の非負整数で、ある条件を満たすものの個数／最大値を求めよ」
といった問題で用いられる
「すでに左桁でN未満が確定しているかどうか」を表す「未満フラグ」を用いて
dp\[左から何桁目まで確定しているか]\[未満フラグ]\[条件を満たしているか] = (個数等)
のDPを考える

```Nim
# 条件を満たす個数の場合
let N=string.input
var dp=Seq[l+1,2,2:0]
dp[0][0][0]=1
for i in 1..N.len:
  for j in 0..1:
    for k in 0..1:
      for x in 0..9:
        if j==0 and x>N[i-1].parseInt: continue
        else: dp[i][(j or x<N[i-1].parseInt).int][(k or f(x)).int]+=dp[i-1][j][k]

echo dp[l][0][1]+dp[l][1][1]
```
