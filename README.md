# FASTA Sequence Length Calculator

## Description

This project provides a Bash script called `fasta_lengths.sh` that reads a FASTA file and calculates the length of each sequence. The script extracts the sequence name from the header line and computes the total sequence length, even if the sequence spans multiple lines.

For each sequence, the script prints the sequence name and its length. At the end, it prints the total number of sequences found in the file.

A test script `test.sh` is included to verify that the program works correctly.

---

## Usage Instructions

First make the script executable:

```
chmod +x fasta_lengths.sh
```

Run the script by providing a FASTA file as the argument:

Example:

```
./fasta_lengths.sh data/sequences.fa
```

Example output:

```
BRCA1    180
TP53     120
EGFR     120
KRAS     60
MYC      117
RB1      60
APC      117
PTEN     61
CDH1     119
VHL      50
PIK3CA   117
BRAF     118
Total sequences: 12
```

---

## Input Format

The input must be in FASTA format, consists of:

- Header lines that begin with the character `>`
- Sequence lines that contain DNA or protein sequences

Example FASTA file:

```
>gene1 Homo sapiens actin
ATGGATCGATCGATCGATCG
ATCGATCGATCGATCGATCG
>gene2 Mus musculus tubulin
ATGCCCAAATTTGGGCCCAAATTT
```

The script extracts the first word after the `>` character as the sequence name.

---

## Output Format

The script prints one line for each sequence containing:

```
sequence_name    sequence_length
```

The sequence name and length are separated by a tab character.

The final line of the output reports the total number of sequences:

```
Total sequences: N
```

---

## Dependencies

This script requires the following tools, which are available on standard Linux systems:

- Bash
- AWK

---

## Assumptions

- The input file is in FASTA format
- Header lines begin with `>`
- The sequence name is the first word in the header line
- Sequence lines may span multiple lines
- The input file is readable

---

## Testing

A test script called `test.sh` is included to verify that the program works correctly.

Make the test script executable:

```
chmod +x test.sh
```

Run the tests:

```
./test.sh
```

The test script performs four tests including:

- Normal input with multiple sequences
- Edge case with a single sequence
- Error case when no argument is provided
- Error case when the file does not exist

Example test output:

```
PASS: normal input
PASS: single sequence
PASS: missing argument
PASS: missing file
```

---

## Academic Integrity / AI Assistance

AI assistance was used for debugging  and drafting documentation for this project. 
AI helped explain the Bash/AWK logic, troubleshoot script errors, and suggest test cases. 
All submitted code was reviewed, tested, and understood before submission.
