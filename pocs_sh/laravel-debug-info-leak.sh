#!/bin/bash
# Converted from pocs\laravel-debug-info-leak.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/"
