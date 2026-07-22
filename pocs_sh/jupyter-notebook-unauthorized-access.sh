#!/bin/bash
# Converted from pocs\jupyter-notebook-unauthorized-access.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/terminals/3"
