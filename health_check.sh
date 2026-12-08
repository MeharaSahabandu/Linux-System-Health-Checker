#!/bin/bash
# 1. Variables: thresholds (CPU_LIMIT, MEM_LIMIT, DISK_LIMIT), report file name with a timestamp
# 2. function system_info    -> hostname, uname, uptime
# 3. function check_cpu      -> top -bn1, work out usage, compare against threshold
# 4. function check_memory   -> free, work out % used, compare against threshold
# 5. function check_disk     -> df, LOOP over each filesystem, warn if above threshold
# 6. function check_services -> LOOP over an array of services, systemctl is-active
# 7. function top_processes  -> ps sorted by cpu/mem
# 8. main: call everything, send output to screen AND report file

# ===== Settings =====
CPU_LIMIT=80
MEM_LIMIT=80
DISK_LIMIT=80


system_info (){
    echo "==========System Information:"
    echo "Hostname: $(hostname)"
    echo "Kernel: $(uname -r)"  
    echo "Uptime: $(uptime -p)"
}

check_cpu(){
    CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
    echo "CPU usage is $CPU_USAGE%"
    if (( $(echo "$CPU_USAGE > $CPU_LIMIT" | bc -l) )); then
        echo "Warning: CPU usage is above threshold of $CPU_LIMIT%"
    fi
}

check_memory(){
    MEM_USAGE=$(free | grep Mem | awk '{print $3/$2 * 100.0}')
    echo "==========Memory usage is $MEM_USAGE%"
    if (( $(echo "$MEM_USAGE > $MEM_LIMIT" | bc -l) )); then
        echo "Warning: Memory usage is above threshold of $MEM_LIMIT%"
    fi
}

check_disk(){
    echo "==========Disk usage:"
    df -h | while read line; do
        USAGE=$(echo $line | awk '{print $5}' | sed 's/%//')
        if [[ $USAGE =~ ^[0-9]+$ ]] && (( USAGE > DISK_LIMIT )); then
            echo "Warning: Disk usage for $(echo $line | awk '{print $1}') is above threshold of $DISK_LIMIT%"
        fi
    done
}

#Main
system_info

check_cpu

check_memory

check_disk