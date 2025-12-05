# Simple Linux File Integrity Checker

This is a beginner-friendly bash script that monitors changes to files by
generating SHA256 hashes and comparing them to a saved baseline.

## Features
- Detects modified files
- Detects new files
- Detects deleted files
- Uses SHA256 for hashing
- Works on any folder

## Usage
Create the baseline:

./check.sh <folder> 

Run again to detect changes:

./check.sh <folder> 

## Example output
See `sample_output/`.

## What this project shows
- Linux file system navigation
- Hashing (sha256sum)
- diff / comm utilities
- Bash scripting fundamentals

