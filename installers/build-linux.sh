#!/bin/bash

VERSION="1.5.2"
SRC_DIR="src/MayShow.Desktop" # user ran script from main folder
NET_VER="net10.0"
if [ ! -d "$SRC_DIR" ]; then
    SRC_DIR= "../src/MayShow.Desktop" # try 
fi
if [ ! -d "$SRC_DIR" ]; then
    echo "Please run from "installers" dir or from main repo directory"
    exit 1
fi
cd "$SRC_DIR"
echo "Building release for linux-x64..."
echo "Running clean..."
rm -rf obj
rm -rf "bin/Release/$NET_VER/linux-x64"
dotnet clean -c Release
echo "Running restore"
dotnet restore -r linux-x64 -p:UseMonoRuntime=false
echo "Running publish..."
dotnet publish -c Release -r linux-x64 -p:StripSymbols=False -p:PublishAot=False -p:UseMonoRuntime=false
echo "Zipping up linux-x64..."
cd "bin/Release/$NET_VER/linux-x64/publish"
zip -r "../../../../MayShow $VERSION linux-x64.zip" .
cd ../../../../../
# -----
echo "Building release for linux-arm64..."
echo "Running clean..."
rm -rf obj
rm -rf "bin/Release/$NET_VER/linux-arm64"
dotnet clean -c Release
echo "Running restore..."
dotnet restore -r linux-arm64 -p:UseMonoRuntime=false
echo "Running publish..."
dotnet publish -c Release -r linux-arm64 -p:StripSymbols=False -p:PublishAot=False -p:UseMonoRuntime=false
cd "bin/Release/$NET_VER/linux-arm64/publish"
zip -r "../../../../MayShow $VERSION linux-arm64.zip" .
cd ../../../../../