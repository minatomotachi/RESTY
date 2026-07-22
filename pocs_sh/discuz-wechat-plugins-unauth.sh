#!/bin/bash
# Converted from pocs\discuz-wechat-plugins-unauth.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/plugin.php?id=wechat:wechat&ac=wxregister"
