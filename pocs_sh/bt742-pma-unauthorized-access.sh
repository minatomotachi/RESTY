#!/bin/bash
# Converted from pocs\bt742-pma-unauthorized-access.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/pma/"
