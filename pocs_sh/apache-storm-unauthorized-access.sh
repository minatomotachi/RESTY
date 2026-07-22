#!/bin/bash
# Converted from pocs\apache-storm-unauthorized-access.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/api/v1/cluster/summary"
