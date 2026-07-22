#!/bin/bash
# Converted from pocs\couchdb-unauth.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/_config"
