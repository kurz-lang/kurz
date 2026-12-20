import std/[strformat, tables]

type Inventory = object
  stock: OrderedTable[string, int]

proc add(inv: var Inventory, item: string, amount: int) =
  inv.stock.mgetOrPut(item, 0) += amount

proc remove(inv: var Inventory, item: string, amount: int) =
  if item notin inv.stock:
    raise newException(ValueError, &"unknown item: {item}")
  let have = inv.stock[item]
  if have < amount:
    raise newException(ValueError, &"not enough {item}: have {have}, need {amount}")
  inv.stock[item] = have - amount

var shop: Inventory
shop.add("apple", 5)
shop.add("pear", 2)
for (item, amount) in {"apple": 3, "pear": 5, "kiwi": 1}:
  try:
    shop.remove(item, amount)
  except ValueError as error:
    echo "error: ", error.msg
for item, amount in shop.stock:
  echo item, " ", amount
