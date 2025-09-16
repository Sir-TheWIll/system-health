#!/bin/bash

echo "=======System Health Report:========="

#1. Disk usage above 70%
echo ""
echo "===========Disk Usage (>70%):=============="
df -h | awk '$5 > 70 { print $1, $5, $6 }'

#2. Memory usage
echo ""
echo "=======Memory  Usage:======="
free | grep Mem | awk '{print $3/$2 * 100.0}'

#3. Top 5 CPU processes
echo ""
echo "=========Top 5 Cpu Processes:========="
ps aux --sort=-%cpu | head -6

#4. Network ping
echo ""
echo "=======Network Ping:========="
ping -c 2 8.8.8.8 && echo "OK" || echo "FAILED"

#5.  Logged in users
echo "Logged In Users"
who
