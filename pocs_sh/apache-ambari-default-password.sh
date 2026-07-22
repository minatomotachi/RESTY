#!/bin/bash
# Converted from pocs\apache-ambari-default-password.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/api/v1/users/admin?fields=*,privileges/PrivilegeInfo/cluster_name,privileges/PrivilegeInfo/permission_name" "Authorization:Basic YWRtaW46YWRtaW4="
