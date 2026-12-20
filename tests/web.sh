#!/bin/bash
# Tests the web features: a server and a client that talk to each other. From the AIPL folder: bash tests/web.sh
compiler=./aipl
[ -f aipl ] || compiler=./aipl.exe
mkdir -p cache

# check name server client...
check() {
    name=$1 server=$2
    shift 2
    $server > cache/server.txt 2>&1 &
    process=$!
    for i in $(seq 100); do
        curl -s http://127.0.0.1:8123/hi > cache/ready.txt && break
        sleep 0.1
    done
    "$@" 2>&1 | tr -d '\r' > cache/client.txt
    kill $process
    wait $process 2> cache/ready.txt
    diff tests/web/client.out cache/client.txt || { echo "FAILED: the web ($name)"; cat cache/server.txt; exit 1; }
}

check "from memory" "$compiler run tests/web/server.aipl" $compiler run tests/web/client.aipl
$compiler build tests/web/server.aipl
$compiler build tests/web/client.aipl
end=
[ -f tests/web/server.exe ] && end=.exe
check "built" tests/web/server$end tests/web/client$end
rm tests/web/server$end tests/web/client$end
echo "The web works"
