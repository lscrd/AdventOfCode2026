#[ To solve this problem, we cut the barcode into segments of increasing lengths and check
   if we can find a common color for each character in the segments (i.e. if we don't encounter
   an inconsistency). We stop when the check is successful.
]#

const Colors = ['r', 'o', 'y', 'g', 'b', 'v']

var barcodes: seq[string]
for line in lines("p04.data"):
  if line.len != 0:
    barcodes.add line

proc cut(str: string; segSize: Positive): seq[string] =
  ## Cut a string into segments of length "segSize" (except for the last one).
  var seg = ""
  for i, ch in str:
    seg.add ch
    if seg.len == segSize:
      result.add seg
      seg.reset()
  if seg.len != 0: result.add seg

proc foundInstrs(barcode: string; n: Positive): bool =
  ## Return true if we can find instructions of length "n" to build "barcode".
  let segs = barcode.cut(n)
  for i in 0..<n:
    var common = '?'
    for seg in segs:
      let c = if i < seg.len: seg[i] else: '?'
      if c != '?':
        if common == '?': common = c
        elif common != c: return false
  result = true

proc instrsLength(barcode: string): int =
  ## Return the length of the instructions to build the barcode.
  for length in 1..barcode.len:
    if barcode.foundInstrs(length):
      return length


### Part 1 ###

var total = 0
for barcode in barcodes:
  total.inc barcode.instrsLength()
echo "Part 1: ", total


### Part 2 ###

var barcode: string
for b in barcodes: barcode.add b
echo "Part 2: ", barcode.instrsLength()



