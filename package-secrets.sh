#!/bin/sh

dir="./secrets-config"

for file in "$dir"/*; do
  [ -f "$file" ] || continue
  echo "creating secret from : $file"
  sudo kubectl apply -f "$file"
  # Do something with "$file"
done