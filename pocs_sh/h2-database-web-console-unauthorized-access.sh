#!/bin/bash
# Converted from pocs\h2-database-web-console-unauthorized-access.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/h2-console"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/h2-console/{{token}}"
