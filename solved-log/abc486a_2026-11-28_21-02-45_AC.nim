include "template.nim"
let
  N = int.input
  S = string.input.toSeq.mapIt(
    if it == 'A':
      "Alpha"
    elif it == 'B':
      "Bravo"
    else:
      "Charlie"
  )
echo S.join(" ")
