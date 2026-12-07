#!/bin/bash

# Check if a number was passed as a command-line argument; otherwise prompt the user
if [ -n "$1" ]; then
    num=$1
else
    read -p "Enter a non-negative integer: " num
fi

# Validate that the input is a non-negative integer
if ! [[ "$num" =~ ^[0-9]+$ ]]; then
    echo "Error: Please enter a valid non-negative integer."
    exit 1
fi

fact=1

# Calculate factorial using a loop
for (( i=2; i<=num; i++ ))
do
    fact=$((fact * i))
done

echo "Factorial of $num is $fact"

