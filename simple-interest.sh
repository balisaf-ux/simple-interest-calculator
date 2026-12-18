#!/bin/bash
# Simple Interest Calculator
# Calculates simple interest from user input: principal, rate of interest and time period.
# Formula: Simple Interest = (Principal x Rate x Time) / 100

is_positive_number() {
  [[ "$1" =~ ^[0-9]+([.][0-9]+)?$ ]] && awk -v n="$1" 'BEGIN { exit !(n > 0) }'
}

read_value() {
  local prompt="$1" value
  while true; do
    read -r -p "$prompt" value
    if is_positive_number "$value"; then
      echo "$value"
      return
    fi
    echo "Please enter a number greater than zero." >&2
  done
}

echo "Simple Interest Calculator"
echo "--------------------------"

principal=$(read_value "Enter the principal amount: ")
rate=$(read_value "Enter the annual rate of interest (%): ")
time=$(read_value "Enter the time period (years): ")

interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN { printf "%.2f", (p * r * t) / 100 }')
total=$(awk -v p="$principal" -v i="$interest" 'BEGIN { printf "%.2f", p + i }')

echo "--------------------------"
echo "Principal:        $principal"
echo "Rate of interest: $rate%"
echo "Time period:      $time years"
echo "Simple interest:  $interest"
echo "Total amount:     $total"
