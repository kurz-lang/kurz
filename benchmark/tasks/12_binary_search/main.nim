proc search(items: openArray[int], target: int): int =
  var (low, high) = (0, items.high)
  while low <= high:
    let middle = (low + high) div 2
    if items[middle] == target: return middle
    if items[middle] < target: low = middle + 1
    else: high = middle - 1
  -1

let items = [1, 3, 5, 7, 9, 11]
echo search(items, 7)
echo search(items, 4)
