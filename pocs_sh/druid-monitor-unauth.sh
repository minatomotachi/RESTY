#!/bin/bash
# Converted from pocs\druid-monitor-unauth.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/druid/index.html"
