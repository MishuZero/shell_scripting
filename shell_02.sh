#!/bin/bash
#################
#purpose: count repeted word
#################


word=mississipi

grep -o "s" <<<"$word" | wc -l
