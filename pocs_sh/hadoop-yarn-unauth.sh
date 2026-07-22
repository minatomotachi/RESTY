#!/bin/bash
# Converted from pocs\hadoop-yarn-unauth.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/ws/v1/cluster/info" "Content-Type:application/json"
