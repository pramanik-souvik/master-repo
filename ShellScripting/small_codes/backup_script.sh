#!/bin/bash
# Backup script using tar and gzip
tar -czf backup_$(date +%F).tar.gz ~/Documents
echo "Backup created."
