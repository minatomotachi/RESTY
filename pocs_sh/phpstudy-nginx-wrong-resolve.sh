#!/bin/bash
# Converted from pocs\phpstudy-nginx-wrong-resolve.yml

name=$(( $RANDOM % (99999999 - 10000000) + 10000000 ))

echo "Using ./bin/httpie.exe to run rule html0..."
./bin/httpie.exe GET "$1/$name.php"

echo "Using ./bin/httpie.exe to run rule html1..."
./bin/httpie.exe GET "$1/index.html"

echo "Using ./bin/httpie.exe to run rule html2..."
./bin/httpie.exe GET "$1/index.html/.php"

echo "Using ./bin/httpie.exe to run rule html3..."
./bin/httpie.exe GET "$1/index.html/.xxx"

echo "Using ./bin/httpie.exe to run rule php0..."
./bin/httpie.exe GET "$1/$name.php"

echo "Using ./bin/httpie.exe to run rule php1..."
./bin/httpie.exe GET "$1/index.php"

echo "Using ./bin/httpie.exe to run rule php2..."
./bin/httpie.exe GET "$1/index.php/.php"

echo "Using ./bin/httpie.exe to run rule php3..."
./bin/httpie.exe GET "$1/index.php/.xxx"
