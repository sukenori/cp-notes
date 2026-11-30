include "template.nim"
import atcoder/extra/structure/sorted_set_map
include "structure/sortedSet.nim"
let T = int.input
loop T:
  let N = int.input
  var b: seq[(int, int)]
  loop N:
    let L, R = int.input
    b.add((R, L))
  b.sort
  var s = (1 .. 10 ^ 5).toSortedSet
  block q:
    for (R, L) in b:
      let i = s.lowerBound(L)
      if s[i] <= R:
        s.eraseAt(i)
      else:
        echo "No"
        break q
    echo "Yes"
