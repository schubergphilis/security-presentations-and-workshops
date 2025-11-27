#!/bin/bash

echo "nameserver 1.1.1.1" > /etc/resolv.conf
apk add pv --quiet 1>&2 2>/dev/null

########################
# include the magic
########################
.  /tmp/demo-magic.sh

export DEMO_PROMT="alpine$ "
# hide the evidence
clear

# Commands here
pe "cat /etc/os-release"

pe "ip addr"

pe "mount -t proc proc proc"
pe "top"

pe "apk add util-linux libcap"
pe "lsns"
pe "capsh --print"

p "exit"