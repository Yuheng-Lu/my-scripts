#!/bin/bash

# Check if a file path was provided
if [ -z "$1" ]; then
  echo "Usage: $0 input.typ"
  exit 1
fi

input_file="$1"
output_file="${input_file%.typ}_cleaned.typ"

# Check if the input file exists
if [ ! -f "$input_file" ]; then
  echo "Error: File '$input_file' not found."
  exit 1
fi

# Remove all asterisks and write to the output file
tr -d '*' < "$input_file" > "$output_file"

echo "Cleaned file created: $output_file"

