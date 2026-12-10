#!/bin/bash

# Step 1: the learner saved the error line from the container logs.

FILE=/root/goapp-error.txt
EXPECTED="PORT environment variable not set"

if [ ! -f "$FILE" ]; then
  echo "File $FILE not found. Save the error line from the container logs to this file."
  exit 1
fi

if ! grep -q "$EXPECTED" "$FILE"; then
  echo "File $FILE does not contain the error line from the container logs."
  exit 1
fi

echo "Step 1 passed."
