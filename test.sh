#!/bin/bash

SCRIPT="./fasta_lengths.sh"

pass_count=0
test_count=0

run_test() {
    test_name="$1"
    expected="$2"
    actual="$3"

    test_count=$((test_count + 1))

    if [ "$actual" = "$expected" ]; then
        echo "PASS: $test_name"
        pass_count=$((pass_count + 1))
    else
        echo "FAIL: $test_name"
        echo "Expected:"
        printf "%s\n" "$expected"
        echo "Got:"
        printf "%s\n" "$actual"
        echo
    fi
}

# Test 1: Normal input
cat > test1.fa << 'EOF'
>gene1 Homo sapiens actin
ATGCATGC
ATGC
>gene2 Mus musculus tubulin
ATGCAA
EOF

expected1=$'gene1\t12\ngene2\t6\nTotal sequences: 2'
actual1=$($SCRIPT test1.fa)
run_test "normal input" "$expected1" "$actual1"

# Test 2: Edge case: One sequence only
cat > test2.fa << 'EOF'
>seq1 single_sequence
ATGCGT
EOF

expected2=$'seq1\t6\nTotal sequences: 1'
actual2=$($SCRIPT test2.fa)
run_test "single sequence" "$expected2" "$actual2"

# Test 3: Error case: Missing argument
expected3='Error: please provide a FASTA file'
actual3=$($SCRIPT 2>&1)
run_test "missing argument" "$expected3" "$actual3"

# Test 4: Error case: Missing file
expected4='Error: file does not exist'
actual4=$($SCRIPT not_a_real_file.fa 2>&1)
run_test "missing file" "$expected4" "$actual4"
