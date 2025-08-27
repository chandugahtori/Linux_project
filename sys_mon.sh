#!/bin/bash
# this tells linux to use bash to run the script 

print_banner(){
	echo"================================"
	echo"Linux System Resource Monitor"
	echo"================================"
	}


get_cpu() {
	echo"============="
	echo"CPU usages"
	echo"============="
	if command -v mpstat &> /dev/null; then 
		mpstat 1 1 | awk '/Average/ && $3 ~ / all/ {printf "CPU usages: %2f%\n", 100- $13}'
	else 
		top -bn1 | grep "Cpu(s)" |awk '{print "Cpu usages: " 100-$8 "%"}'
	fi 
	echo 
	}
# mpstat 1 1 Reports CPU statistics every 1 second, 1 time.

 
get_mem() {
    echo"[Memory Usage]"
    free -h | awk '/Mem:/ {print "Used: "$3" / Total: "$2}'
    echo
}



get_disk() {
    echo"[Disk Usage]"
    df -h --total | awk '/total/ {print "Total: "$2" | Used: "$3" | Free: "$4}'
    echo
}

get_net() {
    echo"[Network Interfaces]"
    ip -br addr | awk '{print $1": "$3}'
    echo
}


top_procs() {
    echo"[Top 5 CPU-consuming Processes]"
    ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
    echo
}



print_banner
get_cpu
get_mem
get_disk
get_net
top_procs



