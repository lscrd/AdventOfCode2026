import std/[strutils, tables]

const WayPoints = "roygbv"

type WayPoint = char

proc dist(current, next: WayPoint): int =
  ## Return the distance between two waypoints.
  result = WayPoints.find(next) - WayPoints.find(current)
  if result <= 0: result += WayPoints.len

let program = readFile("p02.data").strip(leading = false, trailing = true)


### Part 1 ###

var current: WayPoint = 'r'
var totalDist = 0
for next in program:
  totalDist.inc dist(current, next)
  current = next

echo "Part 1: ", totalDist


### Part 2 ###
var available = program.toCountTable()  # Count of available waypoints.
current = 'r'
totalDist = 0
while available.len > 0:
  var maxDist = 0
  var maxWayPoint: WayPoint
  for wayPoint, count in available:
    let d = dist(current, wayPoint)
    if d > maxDist:
      maxDist = d
      maxWayPoint = wayPoint
  totalDist.inc maxDist
  # Update current position and count table.
  current = maxWayPoint
  available.inc maxWayPoint, -1

echo "Part 2: ", totalDist