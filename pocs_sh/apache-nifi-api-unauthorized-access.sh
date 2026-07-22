#!/bin/bash
# Converted from pocs\apache-nifi-api-unauthorized-access.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/nifi-api/flow/current-user"
