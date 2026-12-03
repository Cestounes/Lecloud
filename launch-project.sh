#!/bin/sh

dir="./flux"

for file in "$dir"/*; do
  [ -f "$file" ] || continue
  echo "applying from : $file"
  sudo kubectl apply -f "$file"
  # Do something with "$file"
done