#!/bin/bash
# Converted from pocs\netentsec-icg-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/user/login/checkPermit" "usrname=ns25000&pass=ns25000"
