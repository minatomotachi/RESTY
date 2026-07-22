#!/bin/bash
# Converted from pocs\consul-service-rce.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/v1/agent/self"
