#!/usr/bin/env bash
# Prints gn-args.txt as one line.
grep -v '^\s*#' "$(dirname "$0")/../gn-args.txt" | grep -v '^\s*$' | tr '\n' ' '
