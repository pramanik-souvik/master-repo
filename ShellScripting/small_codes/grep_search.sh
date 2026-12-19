#!/bin/bash
# Simple Interactive Grep Search

read -p "Enter search term: " term
read -p "Enter file path: " file

echo "Searching for '$term' in '$file'..."
grep -i --color=always -n "$term" "$file"