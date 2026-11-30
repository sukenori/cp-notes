include "template.nim"
let
  H, W = int.input
  S = Seq[H: string.input]
var
  q = [(0, 0, 0)].toDeque
  d = Seq[H, W: false]
while q.len > 0:
  let (h, w, a) = q.popFirst
  d[h][w] = true
  for (dh, dw) in [(-1, 0), (0, 1), (1, 0), (0, -1)]:
    let (nh, nw) = (h + dh, w + dw)
    if nh in 0 ..< H and nw in 0 ..< W and not d[nh][nw]:
      if S[nh][nw] == '.':
        if (nh, nw) == (H - 1, W - 1):
          echo a
          quit()
        else:
          q.addFirst((nh, nw, a))
      else:
        for ph in nh - 1 .. nh + 1:
          for pw in nw - 1 .. nw + 1:
            if ph in 0 ..< H and pw in 0 ..< W and S[ph][pw] == '#' and not d[ph][pw]:
              q.addLast((ph, pw, a + 1))
