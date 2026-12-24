#!/bin/bash
# bash bill.sh 2 1   means: 2 rice, 1 dal

source prices.sh

food=$(($1 * rice + $2 * dal))

echo "Food: $food"

total=$((food + 30))
if [ "$food" = 0 ] || [ "$food" -ge 1000 ]; then
  total=$food
fi
echo "Total: $total"
