#!/bin/bash

# Check if two arguments were passed on the command line
if [ $# -eq 2 ]; then
    num1=$1
    num2=$2
else
    # Otherwise, prompt the user to enter two numbers
    read -p "Enter first number: " num1
    read -p "Enter second number: " num2
fi

# Validate that both inputs are valid integers
if ! [[ "$num1" =~ ^-?[0-9]+$ ]] || ! [[ "$num2" =~ ^-?[0-9]+$ ]]; then
    echo "Error: Please enter valid integers."
    exit 1
fi
