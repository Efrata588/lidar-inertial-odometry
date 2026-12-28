#!/bin/bash
ps() { powershell.exe -NoProfile -Command "$1" | tr -d '\r'; }
row() { printf '| %s | %s |\n' "$1" "${2:-not found}"; }
head_() { printf '\n## %s\n\n| Item | Value |\n|---|---|\n' "$1"; }

echo "# System information ($(date '+%Y-%m-%d %H:%M'))"

head_ "Windows host"
row "OS" "$(ps '$o=Get-CimInstance Win32_OperatingSystem; "$($o.Caption) ($($o.Version))"')"
row "CPU" "$(ps '(Get-CimInstance Win32_Processor).Name')"
row "Cores / threads" "$(ps '$c=Get-CimInstance Win32_Processor; "$($c.NumberOfCores) / $($c.NumberOfLogicalProcessors)"')"
row "Physical RAM" "$(ps '"{0:N1} GiB" -f ((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB)')"
row "GPU" "$(ps '(Get-CimInstance Win32_VideoController).Name -join ", "')"
row "Free space on C:" "$(ps '"{0:N0} GiB" -f ((Get-PSDrive C).Free/1GB)')"
row "WSL version" "$(wsl.exe --version | tr -d '\0\r' | head -1 | awk -F': *' '{print $2}')"

head_ "Ubuntu (WSL)"
row "OS" "$(lsb_release -ds)"
row "Kernel" "$(uname -r)"
row "CPU threads available" "$(nproc)"
row "RAM available" "$(free -h | awk '/^Mem:/{print $2}')"
row "Swap" "$(free -h | awk '/^Swap:/{print $2}')"
row "Free space (virtual disk)" "$(df -h ~ | awk 'NR==2{print $4}')"

head_ "Software"
source /opt/ros/humble/setup.bash
row "ROS 2 distribution" "$ROS_DISTRO"
row "RKO-LIO package" "$(dpkg-query -W -f='${Version}' ros-humble-rko-lio 2>/dev/null)"
row "Python" "$(python3 --version | awk '{print $2}')"
row "evo" "$(~/evo_env/bin/pip show evo 2>/dev/null | awk '/^Version/{print $2}')"
row "rosbags" "$(~/evo_env/bin/pip show rosbags 2>/dev/null | awk '/^Version/{print $2}')"
