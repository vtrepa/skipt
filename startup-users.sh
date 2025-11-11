#!/bin/bash

USERLIST="/home/backup-project/users.txt"
LOG="/home/backup-project/logs/action.log"
ERR="/home/backup-project/logs/error.log"

while read USER; do
    id "$USER" &>/dev/null
    if [ $? -ne 0 ]; then
        useradd "$USER" >> "$LOG" 2>> "$ERR"
        echo "$(date) - Created user: $USER" >> "$LOG"
    else
        echo "$(date) - User $USER already exists" >> "$LOG"
    fi
done < "$USERLIST"
