#!/bin/bash
# Converted from pocs\kibana-unauth.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/app/kibana"
