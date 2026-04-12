[[bit]]を用いて[[全探索]]する実装上の工夫
#N~20
```nim
for i in 0 ..< 1 shl N:
  for j in 0 ..< N:
    if (i shr j and 1) == 1:
    else:
```