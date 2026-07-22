#!/bin/bash
# Converted from pocs\ueditor-cnvd-2017-20077-file-upload.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/ueditor/net/controller.ashx?action=catchimage&encode=utf-8" "Accept-Encoding:deflate"
