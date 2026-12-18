#!/bin/bash
if [ -f index.html ]; then
  echo "Static site validated."
else
  echo "index.html missing!"
  exit 1
fi
