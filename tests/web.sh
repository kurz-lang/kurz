#!/bin/bash
# Tests the web features: a server and a client that talk to each other. From the Kurz folder: bash tests/web.sh
compiler=./kurz
[ -f kurz ] || compiler=./kurz.exe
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
    curl -sN --max-time 60 http://127.0.0.1:8123/news/a > cache/news.txt &
    listener=$!
    sleep 1
    "$@" 2>&1 | tr -d '\r' > cache/client.txt
    kill $listener 2> /dev/null
    wait $listener 2> /dev/null
    kill $process
    wait $process 2> cache/ready.txt
    diff tests/web/news.out cache/news.txt || { echo "FAILED: live messages ($name)"; cat cache/server.txt; exit 1; }
    diff tests/web/client.out cache/client.txt || { echo "FAILED: the web ($name)"; cat cache/server.txt; exit 1; }
}

check "from memory" "$compiler run tests/web/server.kurz" $compiler run tests/web/client.kurz
$compiler build tests/web/server.kurz
$compiler build tests/web/client.kurz
end=
[ -f tests/web/server.exe ] && end=.exe
check "built" tests/web/server$end tests/web/client$end
rm tests/web/server$end tests/web/client$end
# HTTPS, where OpenSSL can make a certificate for it
if command -v openssl > /dev/null; then
    MSYS_NO_PATHCONV=1 openssl req -x509 -newkey rsa:2048 -nodes -keyout cache/key.pem -out cache/cert.pem -days 1 -subj "/CN=localhost" 2> /dev/null
    $compiler run tests/web/https.kurz > cache/https.txt 2>&1 &
    process=$!
    rm -f cache/answer.txt
    for i in $(seq 100); do
        curl -sk https://127.0.0.1:8124/hi > cache/answer.txt && break
        sleep 0.1
    done
    kill $process
    wait $process 2> /dev/null
    [ "$(cat cache/answer.txt 2> /dev/null)" = "hi over https" ] || { echo "FAILED: HTTPS"; cat cache/https.txt; exit 1; }
fi
echo "The web works"
