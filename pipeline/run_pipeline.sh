#!/bin/bash
# Main pipeline script that orchestrates the data processing workflow

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Starting the data pipeline..."

# Step 1: Collect data
"$SCRIPT_DIR/collect_data.sh"
if [ $? -ne 0 ]; then
    echo "Error: Data collection failed!"
    exit 1
fi

# Step 2: Process the collected data
"$SCRIPT_DIR/process_data.sh"
if [ $? -ne 0 ]; then
    echo "Error: Data processing failed!"
    exit 1
fi

# Step 3: Generate final report
"$SCRIPT_DIR/generate_report.sh"
if [ $? -ne 0 ]; then
    echo "Error: Report generation failed!"
    exit 1
fi

echo "Pipeline completed successfully!"