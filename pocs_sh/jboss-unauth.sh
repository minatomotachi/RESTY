#!/bin/bash
# Converted from pocs\jboss-unauth.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/jmx-console/"
