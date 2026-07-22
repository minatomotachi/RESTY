#!/bin/bash
# Converted from pocs\springboot-env-unauth.yml


echo "Using ./bin/httpie.exe to run rule spring10..."
./bin/httpie.exe GET "$1/env"

echo "Using ./bin/httpie.exe to run rule spring20..."
./bin/httpie.exe GET "$1/actuator/env"
