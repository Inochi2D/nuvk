#!/bin/sh
shopt -s globstar

truncate -s 0 generated.txt
for f in source/**/*.d; do
  echo $f >> generated.txt
done

# truncate away final newline.
truncate -s -1 generated.txt