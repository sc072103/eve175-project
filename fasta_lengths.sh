#!/bin/bash

# Check for argument
if [ $# -ne 1 ]; then
    echo "Error: please provide a FASTA file"
    exit 1
fi

# Accept a FASTA filename as its only argument
file="$1"

# Check file exists
if [ ! -f "$file" ]; then
    echo "Error: file does not exist"
    exit 1
fi

# Skip header lines and extract the sequence name
# Match lines that start with ">"
awk '/^>/ {

    # If a previous sequence exists, print its name and length
    if (name!="") printf "%s\t%d\n", name, seq_length

    # Extract the sequence name (first word after ">")
    name=$1
    sub(">", "", name)

    # Reset length for the new sequence
    seq_length=0

    # Count this sequence
    count++

    # Move to the next line
    next
}

# Concatenate multi-line sequences and compute length
{
    seq_length += length($0)
}

# Handle the last sequence and print final summary
END {

    # Print the final sequence that was being processed
    if (name!="") printf "%s\t%d\n", name, seq_length

    # Print the total number of sequences
    printf "Total sequences: %d\n", count
}

' "$file"
