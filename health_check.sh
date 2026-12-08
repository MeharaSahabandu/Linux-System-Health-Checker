#!/bin/bash
# 1. Variables: thresholds (CPU_LIMIT, MEM_LIMIT, DISK_LIMIT), report file name with a timestamp
# 2. function system_info    -> hostname, uname, uptime
# 3. function check_cpu      -> top -bn1, work out usage, compare against threshold
# 4. function check_memory   -> free, work out % used, compare against threshold
# 5. function check_disk     -> df, LOOP over each filesystem, warn if above threshold
# 6. function check_services -> LOOP over an array of services, systemctl is-active
# 7. function top_processes  -> ps sorted by cpu/mem
# 8. main: call everything, send output to screen AND report file



#test
echo "starting health check script"