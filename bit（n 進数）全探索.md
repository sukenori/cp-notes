bit を用いて[[全探索]]する実装上の工夫
#N≦20
```nim
for i in 0 ..< 1 shl N:
  for j in 0 ..< N:
    if (i shr j and 1) == 1:
    else:
```
[[n 進数]]であれば、
```nim
for i in 0 ..< n ^ N:
  var x = i
  for j in 0 ..< N:
    let f = x mod n
    x = x div n
    case f:
    of 0:
    of 1:
    ...
    else:
```
もしくは、以下で配列の全組み合わせを生成する
```nim
for i in (0 ..< N).toSeq.repeat(N).product(N):
```
    