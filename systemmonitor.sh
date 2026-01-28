#!/bin/bash

THRESHOLD=80

echo "===============System Usage Check============"
echo " Date : $(date) "
echo ""

#CPU utilization alert

CPU_USAGE=$(top -bn1 | grep 'Cpu(s)' | awk '{print 100 - $8}')

CPU_USAGE=${CPU_USAGE%.*}

if [ "$CPU_USAGE" -ge "$THRESHOLD" ];

then

echo "Alert: CPU usage is high :{$CPU_USAGE}%"

else

echo "CPU usage is normal :{$CPU_USAGE}%"

fi

#RAM Utilization 

RAM_USAGE=$(free | grep Mem | awk '{print($3/$2)*100}')

RAM_USAGE=${RAM_USAGE%.*}

if [ "$RAM_USAGE" -ge "$THREESHOLD" ];

then

echo " Alert RAM usage is High :{$RAM_USAGE}% "

else

echo " RAM usage is normal :{$RAM_USAGE}% "

fi


# DISK Usuage

DISK_USAGE=$(df | tail -1 | awk '{print $5}' | sed 's/%//')

if [ "$DISK_USAGE" -ge "$THREESHOLD" ];

then

echo "Alert Disk usage is high :{$DISK_USAGE}%"

else

echo "Disk usage is normal :{$DISK_USAGE}%"

fi


