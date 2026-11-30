include "template.nim"
let N, M = int.input
import atcoder/extra/structure/set_map
var
  f = Seq[N: 0]
  s = Seq[N: seq[int]]
  v = initSortedSet[(int, int)](true)
loop M:
  let A, B = int.input - 1
  v.erase((f[A], A))
  f[A] -= 1
  v.insert((f[A], A))
  s[A].add(B)
for i in 0 ..< N:
  v.erase((f[i], i))
  for si in s[i]:
    v.erase((f[si], si))
    f[si] -= 1
    v.insert((f[si], si))
  echo (*v.begin())[1] + 1
  for si in s[i]:
    v.erase((f[si], si))
    f[si] += 1
    v.insert((f[si], si))
  v.insert((f[i], i))
