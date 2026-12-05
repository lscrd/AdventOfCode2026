import std/[sets, strformat, strscans, strutils]

type ButtonKind = enum bValue, bMult, bDiv, bRepl, bOct, bBksp

type Button = object
  case kind: ButtonKind
  of bValue, bMult, bDiv:
    value: Natural
  of bRepl:
    old, new: char
  of bOct, bBksp:
    nil

var buttons: seq[Button]

# Read button descriptions.
for item in readLines("p05.data", 1)[0].split():
  let label = item[1..^2]
  var val: int
  var ch1, ch2: char
  buttons.add if label.scanf("$i$.", val): Button(kind: bValue, value: val)
              elif label.scanf("*$i", val): Button(kind: bMult, value: val)
              elif label.scanf("/$i", val): Button(kind: bDiv, value: val)
              elif label.scanf("$c->$c", ch1, ch2): Button(kind: bRepl, old: ch1, new: ch2)
              elif label == "oct": Button(kind: bOct)
              elif label == "bksp": Button(kind: bBksp)
              else: raise newException(ValueError, "invalid button: " & label)


proc apply(button: Button; value: Natural): int =
  ## Apply a button to a value.
  result = case button.kind
           of bValue:
             10 * value + button.value
           of bMult:
             value * button.value
           of bDiv:
             value div button.value
           of bRepl:
             parseInt(($value).replace(button.old, button.new))
           of bOct:
             parseInt(&"{value:o}")
           of bBksp:
             value div 10
  if result > 9999: result = value   # Display limit for part 2.


proc values(buttons: seq[Button]; presses = int.high): HashSet[int] =
  ## Find the values which can be reached using the given number of presses on the given buttons.
  ## By default, the number of presses is, in practice, not limited (int.high).

  # We make a distinction between the current values at some round ("currVals"), the new values
  # obtained at next round ("newVals") and the set of all possible values ("result"). But, in
  # practice, there is no difference between "currVals" and "result".
  var currVals = toHashSet([0])
  result.incl 0
  var press = 1
  var prevCount = 0
  while press <= presses and result.card != prevCount:
    prevCount = result.card
    var newVals: HashSet[int]
    for value in currVals:
      for button in buttons:
        let newValue = apply(button, value)
        newVals.incl newValue
        result.incl newValue
    currVals = newVals
    inc press


proc sum(values: HashSet[int]): int =
  ## Return the sum of the values in the set.
  for val in values:
    result.inc val


### Part 1 ###
echo "Part 1: ", sum(buttons.values(presses = 3))


### Part 2 ###
echo "Part 2: ", sum(buttons.values())



