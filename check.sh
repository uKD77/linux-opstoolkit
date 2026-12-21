#!/usr/bin/env bash

site="$1"

echo "Checking $site"

curl -sI --max-time 5 "https://$site" | head -n 1
