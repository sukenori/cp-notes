#+ 01-BFSではないかと気付いてACはとれたが、実装で全探索BFSと混ざり、本質を欠いた
include "template.nim"
let
  H, W = int.input
  S = Seq[H: string.input]
var
  q = [(0, 0)].toDeque
  d = Seq[H, W: int.inf]
d[0][0] = true
while q.len > 0:
  let (h, w) = q.popFirst
  for (dh, dw) in [(-1, 0), (0, 1), (1, 0), (0, -1)]:
    let (nh, nw) = (h + dh, w + dw)
    if nh in 0 ..< H and nw in 0 ..< W:
      if S[nh][nw] == '.' and d[nh][nw] < d[h][w]:
        d[nh][nw] = d[h][w]
        q.addFirst((nh, nw))
      else:
        for ph in nh - 2 .. nh + 2:
          for pw in nw - 2 .. nw + 2:
            if ph in 0 ..< H and pw in 0 ..< W and abs(ph - h) + abs(pw - w) <= 2 and
                d[ph][pw] < d[h][w] + 1:
              d[ph][pw] = d[h][w] + 1
              q.addLast((ph, pw))
echo d[^1][^1]
