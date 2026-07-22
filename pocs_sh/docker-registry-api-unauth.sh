#!/bin/bash
# Converted from pocs\docker-registry-api-unauth.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/v2/"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/v2/_catalog"
