#!/usr/bin/env bash
set -euo pipefail

if [ -f /etc/default/weather ]; then
    echo "Stored city value found"
    source /etc/default/weather
fi

echo "Stored city value not found, switching to default city"

CITY="${CITY:-Timisoara}"

WEATHER=$(curl -s "wttr.in/${CITY}?format=3")
echo ${WEATHER} > /var/log/weather.log

HOSTNAME=$(hostname)
NOW=$(date '+%Y-%m-%d %H:%M:%S')

DISK_USAGE=$(df -h)
UPTIME=$(uptime -p)

cat > /etc/motd <<EOF
==== Welcome to your Dev VM ====
City: ${CITY}
Weather today: ${WEATHER}
Hostname: ${HOSTNAME}
Time: ${NOW}
Disk usage info:
${DISK_USAGE}
Uptime: ${UPTIME}
===============================
EOF