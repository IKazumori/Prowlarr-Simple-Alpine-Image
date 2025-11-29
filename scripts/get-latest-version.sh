#!/bin/sh

for tool in wget jq; do
	command -v "${tool}" >/dev/null 2>&1 || { echo "${tool} is not installed"; exit 1; } 
done

wget -O - "https://prowlarr.servarr.com/v1/update/master/changes?runtime=netcore&os=linuxmusl" | jq -r '.[0].version'
