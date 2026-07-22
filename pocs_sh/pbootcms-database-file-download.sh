#!/bin/bash
# Converted from pocs\pbootcms-database-file-download.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/data/pbootcms.db"
