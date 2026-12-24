#!/bin/bash
# asks for some bills, and compares the total
failed=no

check() {
  answer=$(bash bill.sh "$1" "$2" | tail -n 1)
  if [ "$answer" = "Total: $3" ]; then
    echo "good: $1 rice, $2 dal, $answer"
  else
    echo "BAD: $1 rice, $2 dal, should be $3, but $answer"
    failed=yes
  fi
}

check 1 0 175
check 2 1 415
check 0 0 0
check 100 50 19250

if [ "$failed" = yes ]; then
  exit 1
fi
