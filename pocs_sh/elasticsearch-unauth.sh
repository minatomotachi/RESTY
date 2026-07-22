#!/bin/bash
# Converted from pocs\elasticsearch-unauth.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/_cat"
