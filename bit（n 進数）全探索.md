[[bit]]を用いて[[全探索]]する実装上の工夫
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
  for j in 0 ..< N:
    if i div (n ^ j) mod n == 0:
```
もしくは
```nim
for i in (0 ..< N).toSeq.repeat(N).product(N):
```
    