include "template.nim"
let N, Q = int.input
var a = (1 .. N).toSeq
loop Q:
  let K = int.input
  a = a[0 ..< K].reversed.mapIt(-it) & a[K ..< N]
echo a.join("\n")
