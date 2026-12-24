#!/bin/bash

# Wesley Gomersall
# Thursday, 22 October, 2026, 09:45:06
# This script intended to run as an automated job once per day

SOURCE='/home/username'
TARGET_PARENT='/run/user/path/to/mounted/dir/'
BACKUP_DIR_BASENAME="username-Machine" # Don't use '_', will be changed to '-'
LOG_FILE_DIR='/home/username/.rsync/logs'
LOG_FILE_LABEL='backup_2_some_server' # combined with a timestamp for logging
# Only edit the above variables, don't touch below this line

################################ Format Variables #############################

TEMP_SOURCE=$(echo "$SOURCE" | sed 's:/*$::')
SOURCE="$TEMP_SOURCE"/ # source dir should end in '/'

TEMP_TARGET_PARENT=$(echo "$TARGET_PARENT" | sed 's:/*$::')
TARGET_PARENT="$TEMP_TARGET_PARENT" # target dir should NOT end in '/'

TEMP_BACKUP_DIR_BASENAME=$(echo "$BACKUP_DIR_BASENAME" | sed 's/_/-/g')
BACKUP_DIR_BASENAME="$TEMP_BACKUP_DIR_BASENAME" # shouldn't contain '_'

###############################################################################

mkdir -p $LOG_FILE_DIR
TIMESTAMP=$(date +"%Y%m%d-%H%M%S")
BACKUP_DIR="$BACKUP_DIR_BASENAME"_"$TIMESTAMP"
LOG_FILE="$LOG_FILE_DIR/$TIMESTAMP"_"$LOG_FILE_LABEL"

NIGHTLY_NECESSARY=true
SUCCESSFUL_NIGHTLY=false
NIGHTLY_PARENT="$TARGET_PARENT/Nightly"
NIGHTLY_TARGET="$NIGHTLY_PARENT/$BACKUP_DIR/"
KEEP_NIGHTLY=7
SECONDSPERDAY=$(( (60 * 60 * 24) - 1 ))
mkdir -p $NIGHTLY_PARENT

MONTHLY_NECESSARY=true
SUCCESSFUL_MONTHLY=false
MONTHLY_PARENT="$TARGET_PARENT/Monthly"
MONTHLY_TARGET="$MONTHLY_PARENT/$BACKUP_DIR/"
KEEP_MONTHLY=1
SECONDSPERMONTH=$(( (60 * 60 * 24 * 30) - 1 ))
mkdir -p $MONTHLY_PARENT

###############################################################################

backup() {
    rsync \
        -ah \
        --no-links --no-perms \
        --filter=':- .rsyncignore' \
        --delete \
        $1 $2
}

###############################################################################

exec &>> "$LOG_FILE" # redirect stdout and stderr to $LOG_FILE
set -e # Exit if any command fails

# Current timestamp in seconds since epoch
TS1=$(date -d $(echo "$TIMESTAMP" | cut -d '_' -f 2 | cut -d '-' -f 1) +%s)

echo "Automated backup initiated at $(date)"

###############################################################################

# First check for an older backup to write over, saving data transfer
for backup in "$NIGHTLY_PARENT"/*/; do 
    if [ -d "$backup" ]; then 
        if [[ $(basename "$backup") =~ ^"$BACKUP_DIR_BASENAME"* ]]; then

            dateofbackup=$(echo $(basename "$backup") | cut -d '_' -f 2 | cut -d '-' -f 1)
            TS2=$(date -d "$dateofbackup" +%s)

            if (( TS2 + KEEP_NIGHTLY * SECONDSPERDAY < TS1 )); then
                echo "Found nightly backup $(basename $backup) older than $KEEP_NIGHTLY days."

                if [[ "$SUCCESSFUL_NIGHTLY" = false ]]; then
                    echo "...Renaming $backup to $NIGHTLY_TARGET"
                    mv $backup $NIGHTLY_TARGET
                    echo "...Backing up to $NIGHTLY_TARGET"
                    backup $SOURCE $NIGHTLY_TARGET && SUCCESSFUL_NIGHTLY=true

                else
                    echo "...Removing old backup at $backup"
                    rm -r $backup 
                fi
            elif (( TS2 + SECONDSPERDAY > TS1 )); then
                echo "Found nightly backup $(basename $backup) newer than 1 day."
                NIGHTLY_NECESSARY=false
            fi
        fi
    fi
done
                
if [[ "$NIGHTLY_NECESSARY" = false ]]; then
    echo "No nightly backup necessary."
else
    # If there backup was not completed using an older existing backup, create new backup 
    if [[ "$SUCCESSFUL_NIGHTLY" = false && "$NIGHTLY_NECESSARY" = true ]]; then
        echo "Found no backups older than $KEEP_NIGHTLY days."
        echo "Creating new backup $NIGHTLY_TARGET"
        mkdir -p $NIGHTLY_TARGET
        backup $SOURCE $NIGHTLY_TARGET && SUCCESSFUL_NIGHTLY=true
    fi
    
    if [[ "$SUCCESSFUL_NIGHTLY" = true ]]; then
        echo "Nightly backup successfully completed at $(date)"
    fi 
fi

###############################################################################

# First check for an older backup to write over, saving data transfer
for backup in "$MONTHLY_PARENT"/*/; do 
    if [ -d "$backup" ]; then 
        if [[ $(basename "$backup") =~ ^"$BACKUP_DIR_BASENAME"* ]]; then

            dateofbackup=$(echo $(basename "$backup") | cut -d '_' -f 2 | cut -d '-' -f 1)
            TS2=$(date -d "$dateofbackup" +%s)

            if (( TS2 + KEEP_NIGHTLY * SECONDSPERMONTH < TS1 )); then
                echo "Found monthly backup $(basename $backup) older than $(( $KEEP_MONTHLY * 30 )) days."

                if [[ "$SUCCESSFUL_MONTHLY" = false ]]; then
                    echo "...Renaming $backup to $MONTHLY_TARGET"
                    mv $backup $MONTHLY_TARGET
                    echo "...Backing up to $MONTHLY_TARGET"
                    backup $SOURCE $MONTHLY_TARGET && SUCCESSFUL_MONTHLY=true

                else
                    echo "...Removing old backup at $backup"
                    rm -r $backup 
                fi
            elif (( TS2 + SECONDSPERMONTH > TS1 )); then
                echo "Found monthly backup $(basename $backup) newer than 30 days."
                MONTHLY_NECESSARY=false
            fi
        fi
    fi
done
                
if [[ "$MONTHLY_NECESSARY" = false ]]; then
    echo "No monthly backup necessary."
else
    # If there backup was not completed using an older existing backup, create new backup 
    if [[ "$SUCCESSFUL_MONTHLY" = false ]]; then
        echo "Found no monthly backups older than $(( $KEEP_MONTHLY * 30 )) days."
        echo "Creating new backup $MONTHLY_TARGET"
        mkdir -p $MONTHLY_TARGET
        backup $SOURCE $MONTHLY_TARGET && SUCCESSFUL_MONTHLY=true
    fi
    
    if [[ "$SUCCESSFUL_MONTHLY" = true ]]; then
        echo "Monthly backup successfully completed at $(date)"
    fi 
fi

###############################################################################

echo "Automated backup script complete at $(date)"

exit
