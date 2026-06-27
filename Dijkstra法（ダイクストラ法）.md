非負の重み付きグラフの最短距離を $O((N+M)log N$ で求めるアルゴリズム #N≦2e5
優先度付きキュー（HeapQueue）を用いて、そのときのキューにある始点からの距離が最短の頂点から確定させていく（そこから次の展開を検討に加え、それ以降そこからの展開は検討しない）
（実装は[[グラフの実装#重みあり無向グラフ]]前提）
```Nim
var
  q = [(w:0, u:0)].toHeapQueue
  w = Seq[N: int.inf]
w[0] = 0
while q.len > 0:
  let u = q.pop
  if u.w == w[u.u]:
    for v in g[u.u]:
      let nw = u.w + v.w
      if nw < w[v.t]:
        w[v.t] = nw
        q.push((nw, v.t))
echo w.join(" ")
```
（到達不能頂点は`int.inf`のまま）
[[最短距離の経路復元]]もできる