#!/bin/bash
# File operations: copy, move, delete
cp source.txt copy_source.txt
ls
echo "----------------------------"
mv copy_source.txt moved_source.txt
ls
echo "----------------------------"
rm -f moved_source.txt
ls
echo "File operations completed."
