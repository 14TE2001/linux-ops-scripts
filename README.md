# linux-ops-scripts
Bash and Python scripts for Linux health checks, log cleanup and AWS reporting

# Health Check Script
Just a quick script I put together to check on the server's health without having to run a bunch of separate commands.
### What it checks:
- Current memory usage
- Top 5 CPU-heavy processes
- Disk space usage
- System load time
- Prints a warning if CPU usage goes over 80%
### How to run it:
```bash
./health_check.sh
