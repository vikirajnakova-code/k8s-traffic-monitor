#!/bin/bash


read -p "Start time: " start_time
read -p "End time: " end_time

#echo $start_time
#echo $end_time

echo "-----------------------------------"
sed -n "/${start_time}/,/${end_time}/p" viki.log

echo "----------------------------"
awk -v start="$start_time" -v end="$end_time" '
{
    current_time = $1 " " $2

    gsub(/[\[\]]/, "", current_time)

    if (current_time >= start && current_time <= end) {
       print $0
    }
}' viki.log
