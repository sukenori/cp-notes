bit を用いて[[全探索]]する実装上の工夫 #N≦20
```Nim
for i in 0 ..< 1 shl N:
  for j in 0 ..< N:
    if (i shr j and 1) == 1:
    else:
```
[[n 進数]]であれば、
```Nim
for i in 0 ..< n ^ N:
  var x = i
  loop N:
    let f = x mod n
    x = x div n
    case f:
    of 0:
    of 1:
    ...
    else:
```
もしくは、以下で配列の全組み合わせを生成する（[[順列・組み合わせ（写像12相）]]における重複順列の全列挙）
```Nim
for i in (0 ..< n).toSeq.repeat(N).product:
```