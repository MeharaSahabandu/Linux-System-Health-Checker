# 🐧 Linux System Health Checker

A simple Bash script that checks the health of a Linux machine and shows the status of CPU, memory, disk usage, and running services.

Built as a learning project to practise Linux commands and Bash scripting.

## Features

- 🖥️ **System info**: hostname, kernel version, uptime
- ⚙️ **CPU usage**: warns if usage is above a set limit
- 🧠 **Memory usage**: warns if RAM usage is above a set limit
- 💾 **Disk usage**: checks every disk and warns if one is getting full

## Requirements

- Linux with Bash
- `systemd` (for `systemctl`)
- `bc` (used for decimal comparisons)

## Installation

```bash
git clone https://github.com/MeharaSahabandu/Linux-System-Health-Checker.git
chmod +x health_check.sh
```

## Usage

```bash
./health_check.sh
```

## Sample Output

```
==========System Information:
Hostname: mehara-VivoBook-ASUSLaptop-X513EPN-X513EP
Kernel: 7.0.0-43-generic
Uptime: up 1 week, 4 days, 7 hours, 53 minutes
CPU usage is 20.2%
==========Memory usage is 58.8117%
==========Disk usage:
Warning: Disk usage for /dev/nvme0n1p2 is above threshold of 80%
Warning: Disk usage for efivarfs is above threshold of 80%
```

## Configuration

You can change the warning limits and the list of services at the top of `health_check.sh`:

```bash
CPU_LIMIT=80
MEM_LIMIT=80
DISK_LIMIT=80
SERVICES=("[service1]" "[service2]" "[service3]")
```

## Commands Used

| Command | Purpose |
|---|---|
| `top` | CPU usage |
| `free` | Memory usage |
| `df` | Disk usage |
| `uptime`, `uname`, `hostname` | System information |
| `grep`, `awk`, `tr` | Extracting values from command output |

## Future Improvements

- [ ] Save a health report to a file with a timestamp
- [ ] Show the top processes by CPU and memory
- [ ] Colored output
- [ ] Run automatically with cron