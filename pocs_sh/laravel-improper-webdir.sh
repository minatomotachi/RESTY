#!/bin/bash
# Converted from pocs\laravel-improper-webdir.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/storage/logs/laravel.log"
