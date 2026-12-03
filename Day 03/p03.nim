
type Grid = seq[string]

# Read grid.
var grid: Grid
for line in lines("p03.data"):
  if line.len > 0:
    grid.add line

let maxRow = grid.high
let maxCol = grid[0].high


### Part 1 ###

proc nonRotatedSquareCount1(grid: Grid; startRow, startCol: Natural): int =
  ## Return the number of non-rotated squares with top-left corner at (startRow, startCol).
  let delta = min(maxRow - startRow, maxCol - startCol)   # Limit to remain in the grid.
  for iCol in (startCol + 1) .. (startCol + delta):
    if grid[startRow][iCol] == '#':   # Check top-right corner.
      let iRow = startRow + (iCol - startCol)
      if grid[iRow][startCol] == '#' and grid[iRow][iCol] == '#':   # Check remaining corners.
        inc result

var count = 0
for iRow in 0 .. maxRow:
  for iCol in 0 .. maxCol:
    if grid[iRow][iCol] == '#':
      count.inc grid.nonRotatedSquareCount1(iRow, iCol)

echo "Part 1: ", count


### Part 2 ###

proc rotatedSquareCount(grid: Grid; startRow, startCol: Natural): int =
  ## Return the number of rotated squares with top-left corner at (startRow, startCol).
  let lastRow = min(maxRow - 1, startRow + startCol)
  for iRow in startRow .. lastRow:
    for iCol in (startCol + 1) .. maxCol:
      if grid[iRow][iCol] == '#':       # Check top-right corner.
        let deltaCol = iCol - startCol
        let deltaRow = iRow - startRow
        if iRow + deltaCol > maxRow: break  # Make sure bottom-right corner is in the grid.
        if grid[startRow + deltaCol][startCol - deltaRow] == '#' and
           grid[iRow + deltaCol][iCol - deltaRow] == '#':   # Check remaining corners.
             inc result

count = 0
for iRow in 0 .. maxRow:
  for iCol in 0 .. maxCol:
    if grid[iRow][iCol] == '#':
      count.inc grid.rotatedSquareCount(iRow, iCol)

echo "Part 2: ", count
