#!/bin/bash
# Smart Log Analyzer

file="/small_code/log_analyzer.sh"

echo "Analyzing $file..."
echo "Errors:   $(grep -i "error" "$file" | wc -l)"
echo "Warnings: $(grep -i "warn"  "$file" | wc -l)"
echo "Infos:    $(grep -i "info"  "$file" | wc -l)"