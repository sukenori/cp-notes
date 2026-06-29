最大（連続）部分配列和
DPとして考える
A[i]まで
そこまでの部分配列和
```Nim
var
  s,m,a=0
#sは累積和、mは累積和の最小値、aが連続区間最大値
for i in 0..<N:
  s+=A[i]
  m.min=s
  a.max=s-m
```
