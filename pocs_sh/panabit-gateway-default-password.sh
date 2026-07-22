#!/bin/bash
# Converted from pocs\panabit-gateway-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/login/userverify.cgi" "username=admin&password=panabit"
