#!/bin/bash

date +"%A %B %d, %I:%M %p"
uptime
mpstat -P ALL 1 1 | tail -n 18 
free -h 
iostat -m 1 1 | tail -n 7 | head -n 5
df -h -x devtmpfs -x tempfs
sensors
top -b -n 1 | head -n 17 | tail -n 11
