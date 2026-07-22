#!/bin/bash
# Converted from pocs\spark-api-unauth.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/v1/submissions"
