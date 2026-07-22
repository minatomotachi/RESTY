#!/bin/bash
# Converted from pocs\zabbix-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/index.php" "name=Admin&password=zabbix&autologin=1&enter=Sign+in"
