#!/bin/bash
# Data processing script

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
OUTPUT_DIR="$SCRIPT_DIR/output"

# Check if input data exists
if [ -f "$OUTPUT_DIR/raw_data.txt" ]; then
    # Process the data
    cat "$OUTPUT_DIR/raw_data.txt" | tr 'a-z' 'A-Z' > "$OUTPUT_DIR/processed_data.txt"
    echo "Data processed successfully!"
    exit 0
else
    echo "Error: Input data not found!"
    exit 1
fi