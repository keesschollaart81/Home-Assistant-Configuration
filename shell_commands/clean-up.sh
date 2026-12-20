#!/bin/sh
# Remove old camera snapshots and backups. Missing folders are not an error.
[ -d /media/motion ] && find /media/motion -type f -mtime +4 -delete
[ -d /backup ] && find /backup -maxdepth 1 -type f -name '*.tar' -mtime +90 -delete
exit 0
