#!/bin/bash

# Simple File Integrity Checker

FOLDER="$1"
BASELINE="baseline.txt"

if [ -z "$FOLDER" ]; then
    echo "Usage: $0 <folder>"
    exit 1
fi

if [ ! -d "$FOLDER" ]; then
    echo "Error: $FOLDER is not a directory."
    exit 1
fi

echo "Checking integrity for folder: $FOLDER"
echo

# If no baseline exists, create one
if [ ! -f "$BASELINE" ]; then
    echo "No baseline found. Creating baseline..."
    find "$FOLDER" -type f -exec sha256sum {} \; > "$BASELINE"
    echo "Baseline created: $BASELINE"
    exit 0
fi

# Create a new hash list for comparison
TEMPFILE=$(mktemp)
find "$FOLDER" -type f -exec sha256sum {} \; > "$TEMPFILE"

echo "--- File Integrity Check Results ---"
echo

# Detect modified files
echo "Modified files:"
diff "$BASELINE" "$TEMPFILE" | grep "^>" | awk '{print $2}' || echo "None"
echo

# Detect new files
echo "New files:"
comm -13 <(cut -d' ' -f3- "$BASELINE" | sort) <(cut -d' ' -f3- "$TEMPFILE" | sort) || echo "None"
echo

# Detect deleted files
echo "Deleted files:"
comm -23 <(cut -d' ' -f3- "$BASELINE" | sort) <(cut -d' ' -f3- "$TEMPFILE" | sort) || echo "None"
echo

rm "$TEMPFILE"
echo "Done."

