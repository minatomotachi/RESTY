#!/bin/bash
# Converted from pocs\iis-put-getshell.yml

filename="randomLowercase(6)"
fileContent="randomLowercase(6)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe PUT "$1/$filename.txt" "$fileContent
"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/$filename.txt"
