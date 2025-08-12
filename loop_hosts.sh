#!/bin/sh
#
# muonato/loop_hosts.sh @ GitHub (12-AUG-2025)
#
# Bash snippet to loop hosts for remote ssh
#
# Usage:
#       Import hostnames from Ansible hosts file to 'serverlist' file (or create from scratch)
#       $ grep -v -e ^$ -e "^[\[|#]" /data/ansible/hosts/my_hosts | sort --unique > serverlist
#
#       Set Internal Field Separator and read hostnames
#       $ IFS=$' ' read -d '' -r -a servers < serverlist
#
#       $ bash loop_hosts.sh
#
# Parameters:
#       none
#
# Examples:
# Check uptime and systemd
for server in ${servers[@]}; do echo -e "\n$server\n==================="; ssh $server "uptime;sudo systemctl --failed"; done

# Check docker-ce version
for server in ${servers[@]}; do echo -e "\n$server\n==================="; ssh $server sudo dnf info docker-ce --disableexcludes=all|grep -B 1 -A 2 "docker-ce"; done

# Remove old kernels
for server in ${servers[@]}; do echo -e "\n$server\n==================="; ssh $server sudo dnf remove --oldinstallonly --assumeyes; done
