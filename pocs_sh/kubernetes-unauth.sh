#!/bin/bash
# Converted from pocs\kubernetes-unauth.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/api/v1/nodes"
