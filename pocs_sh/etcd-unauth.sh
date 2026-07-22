#!/bin/bash
# Converted from pocs\etcd-unauth.yml

r1="randomLowercase(32)"
r2="randomLowercase(32)"
r3="randomLowercase(32)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe PUT "$1/v2/keys/$r1?dir=true"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe PUT "$1/v2/keys/$r1/$r2?prevExist=false" "Content-Type:application/x-www-form-urlencoded" "value=$r3"

echo "Using ./bin/httpie.exe to run rule r2..."
./bin/httpie.exe GET "$1/v2/keys/$r1/$r2?quorum=false&recursive=false&sorted=false"
