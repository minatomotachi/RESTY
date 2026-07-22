#!/bin/bash
# Converted from pocs\influxdb-unauth.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/ping"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/query?q=show%20users"
