include "template.nim"
let
  K = int.input
  A = Seq[K: int.input]
echo if 9 in A: A.min else: -1
