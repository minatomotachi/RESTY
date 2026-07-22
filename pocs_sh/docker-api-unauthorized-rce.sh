#!/bin/bash
# Converted from pocs\docker-api-unauthorized-rce.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/info"
