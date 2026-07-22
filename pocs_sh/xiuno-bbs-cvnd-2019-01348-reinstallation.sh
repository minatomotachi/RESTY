#!/bin/bash
# Converted from pocs\xiuno-bbs-cvnd-2019-01348-reinstallation.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/install/" "Accept-Encoding:deflate"
