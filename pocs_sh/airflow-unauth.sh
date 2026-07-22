#!/bin/bash
# Converted from pocs\airflow-unauth.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/admin/"
