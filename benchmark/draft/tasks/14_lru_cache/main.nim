import std/[options, tables]

type Cache = object
  size: int
  items: OrderedTable[string, int]

proc put(cache: var Cache, key: string, value: int) =
  cache.items.del key
  cache.items[key] = value
  if cache.items.len > cache.size:
    for oldest in cache.items.keys:
      cache.items.del oldest
      break

proc get(cache: var Cache, key: string): Option[int] =
  if key in cache.items:
    result = some cache.items[key]
    cache.put(key, result.get)

proc show(value: Option[int]) =
  echo if value.isSome: $value.get else: "none"

var cache = Cache(size: 2)
cache.put("a", 1)
cache.put("b", 2)
show cache.get("a")
cache.put("c", 3)
show cache.get("b")
show cache.get("c")
