# Weather MOTD
This project creates a "Message of the Day" (MOTD) for a Linux system that displays the current weather, disk usage, uptime, and other system information. The weather is fetched from the wttr.in service based on a configurable city.

## Files
- /usr/local/sbin/weather.sh: The main script that fetches the weather and generates the MOTD file.

- /etc/systemd/system/weather.service: The service that runs on system startup.

- /etc/default/weather: An environment configuration file to set the city for weather lookup.

## Installation
Place the files: Copy the provided files to their respective locations.

```bash
sudo cp weather.sh /usr/local/sbin/
sudo cp weather.service /etc/systemd/system/
sudo cp weather /etc/default/weather
```


## Make the script executable: Ensure the weather.sh script has execute permissions.

```bash
sudo chmod +x /usr/local/sbin/weather.sh
```


## Configuration
To change the city, edit the /etc/default/weather file:

```bash
sudo nano /etc/default/weather
```


## Change the CITY value to your desired location, for example:

```bash
CITY=Timisoara
```


## Restart the service to apply the changes made
```bash
sudo systemctl restart weather.service
```

## Verification
After running the script or starting the service, you can verify the output by viewing the MOTD file.

```bash
cat /etc/motd
```


## Example Output
After a successful run, the /etc/motd file will contain something similar to this:

```bash
==== Welcome to your Dev VM ====
City: Timisoara
Weather today: Timisoara: ☀️   +20°C
Hostname: ip-172-31-16-113.eu-north-1.compute.internal
Time: 2025-08-19 11:28:01
Disk usage info:
Filesystem        Size  Used Avail Use% Mounted on
devtmpfs          4.0M     0  4.0M   0% /dev
tmpfs             1.9G     0  1.9G   0% /dev/shm
tmpfs             766M  432K  766M   1% /run
/dev/nvme0n1p1    100G  2.2G   98G   3% /
tmpfs             1.9G     0  1.9G   0% /tmp
/dev/nvme0n1p128   10M  1.3M  8.7M  13% /boot/efi
tmpfs             383M     0  383M   0% /run/user/1000
Uptime: up 23 minutes
```
