#!/bin/bash
###################
#Author: Rakibul Hasan
#Date: 2026-02-25
#Purpose: find numbers which is divisible by 3 & 5 not by 15
#######################

for i in {1..100}; do
  if (( (i % 3 == 0 || i % 5 == 0) && i % 15 != 0 )); then
    echo "$i"
  fi
done
