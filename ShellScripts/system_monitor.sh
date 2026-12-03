
#!/bin/bash

echo "===== SYSTEM MONITOR ====="

echo "Current Date and Time:"
date

echo "Current User:"
whoami

echo "System Information:"
uname -a

echo "Disk Usage:"
df -h

echo "Memory Information:"
powershell.exe -NoProfile -Command "Get-CimInstance Win32_OperatingSystem | Select-Object TotalVisibleMemorySize,FreePhysicalMemory"