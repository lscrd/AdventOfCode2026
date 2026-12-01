import std/[algorithm, strutils, tables]

var ids: CountTable[Natural]
for id in lines("p01.data"):
  ids.inc parseInt(id)

proc first3Product(ids: CountTable[Natural]): int =
  ## Return the product of the first three ids.
  result = 1
  var count = 0
  for id in ids.keys:
    inc count
    result *= id
    if count == 3: break

### Part 1 ###
ids.sort(Descending)
echo "Part 1: ", ids.first3Product()

### Part 2 ###
ids.sort(Ascending)
echo "Part 2: ", ids.first3Product()
