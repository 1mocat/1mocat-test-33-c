#!/bin/bash
# Data collection script

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
OUTPUT_DIR="$SCRIPT_DIR/output"

# Try to write to the output directory
mkdir -p "$OUTPUT_DIR"
echo "test data" > "$OUTPUT_DIR/raw_data.txt"

if [ $? -eq 0 ]; then
    echo "Data collected successfully!"
    exit 0
else
    echo "Failed to collect data!"
    exit 1
fi