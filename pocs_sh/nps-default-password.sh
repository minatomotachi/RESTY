#!/bin/bash
# Converted from pocs\nps-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/login/verify" "username=admin&password=123"
