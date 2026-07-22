#!/bin/bash
# Converted from pocs\rabbitmq-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/api/whoami"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/api/whoami" "Authorization:Basic Z3Vlc3Q6Z3Vlc3Q="
