import std/[asyncdispatch, httpclient, os, strformat]

proc describe(url: string): Future[string] {.async.} =
  let client = newAsyncHttpClient()
  defer: client.close()
  try:
    let response = await client.get(url)
    let body = await response.body
    return &"{url} {response.code.int} {body.len}"
  except CatchableError:
    return "failed"

var pending: seq[Future[string]]
for url in commandLineParams():
  pending.add describe(url)
for line in waitFor all(pending):
  echo line
