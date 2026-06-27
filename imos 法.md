区間全域に $v$ を加えるというクエリを繰り返すにあたり、区間の入りの位置に $+v$、出の次の位置に $-v$ を立ててから[[累積和]]をとることで同様の効果を得る方法 #N≦1e6
###### 一次元
$[l, r]$ に対して $v$ を加える
```Nim
var s = Seq[N + 1: 0]
let Q = int.input
loop Q:
  let
    l, r = int.input(-1)
    v = int.input
  s[l] += v
  s[r + 1] -= v
s = s.cumsummed
```

###### 二次元
$[hl, hh][wl, wh]$ に対して $v$ を加える
```Nim
var s = Seq[H + 1, W + 1: 0]
let Q = int.input
loop Q:
  let
    hl, wl, hh, wh = int.input(-1)
    v = int.input
  s[hl][wl] += v
  s[hh + 1][wl] -= v
  s[hl][wh + 1] -= v
  s[hh + 1][wh + 1] += v
# s の二次元累積和をとる
```
###### 特殊な座標系（三角形、六角形など）