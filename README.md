# Server Performance Stats

A simple and lightweight Bash script to instantly analyze and display basic server performance statistics. This tool is designed to be run on any standard Linux server without requiring external dependencies.

## Features

- **System Information:** Displays OS version, system uptime, and load averages.
- **CPU Usage:** Calculates and displays total CPU utilization percentage.
- **Memory Usage:** Shows total, used, and free memory (along with usage percentage).
- **Disk Usage:** Reports storage metrics for the root (`/`) directory.
- **Process Monitoring:** Lists the Top 5 processes consuming the most CPU and Memory.
- **Security & Users:** Displays currently logged-in users and counts recent failed SSH login attempts.

## Prerequisites

- A Linux-based operating system.
- Bash shell.
- (Optional) `sudo` privileges if you want to view failed login attempts.

## Installation & Usage

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/zubair-gulbarge/server-stats.git](https://github.com/zubair-gulbarge/server-stats.git)
   cd server-stats
