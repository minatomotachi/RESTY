#!/bin/bash
# Converted from pocs\grafana-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/login" "Content-Type:application/json" "{\"user\":\"admin\",\"password\":\"admin\"}"
