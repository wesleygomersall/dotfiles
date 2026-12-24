#!/bin/bash

while true; do
    case "`xscreensaver-command -time | egrep -o ' blanked|non-blanked|locked'`" in
    " blanked")     [ $LAST != "blank" ]
        LAST="blank" 
        sleep 900 # Will try to lock if user doesn't unlock in 15 minutes
        xscreensaver-command -watch | while read -r line; do
            if [[ ${line::1} == U ]]; then 
                cinnamon-screensaver-command -l # Lock with cinnamon lock screen
            fi
        done
        ;;
    "non-blanked")  [[ $LAST != "unblank" ]] && LAST="unblank" ;;
    "locked")       [[ $LAST != "lock" ]] && LAST="lock" ;;
  esac
  sleep 60 # only check every xscreensaver status every minute
done
