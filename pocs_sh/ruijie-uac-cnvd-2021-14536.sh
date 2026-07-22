#!/bin/bash
# Converted from pocs\ruijie-uac-cnvd-2021-14536.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/login.php"
