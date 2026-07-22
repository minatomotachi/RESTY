#!/bin/bash
# Converted from pocs\go-pprof-leak.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/debug/pprof/"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/debug/pprof/goroutine?debug=1"
