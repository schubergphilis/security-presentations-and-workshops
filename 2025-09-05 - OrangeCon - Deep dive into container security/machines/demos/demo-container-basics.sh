#!/bin/bash

########################
# include the magic
########################
. /vagrant/tools/demo-magic.sh

# hide the evidence
clear

# Commands here

cd ~
sudo rm -rf alpine/ 1>&2 2>/dev/null

# CHROOT
pei "mkdir alpine"
pe "cd alpine"
pe "curl -o alpine.tar.gz https://dl-cdn.alpinelinux.org/alpine/v3.20/releases/x86_64/alpine-minirootfs-3.20.2-x86_64.tar.gz"
pe "tar xvf alpine.tar.gz"
pe "cd .."
pe "ls"
pe "cat /etc/os-release"

# .. get demo
cp "/vagrant/tools/demo-magic.sh" "alpine/tmp/demo-magic.sh"
cp "/vagrant/demos/demo-container-basics-alpine1.sh" "alpine/tmp/demo1.sh"


p "sudo chroot alpine sh"
echo "nameserver 1.1.1.1" > alpine/etc/resolv.conf
sudo chroot alpine apk add bash pv --quiet 1>&2 2>/dev/null
sudo chroot alpine bash /tmp/demo1.sh

# Namespaces
pe "sudo umount alpine/proc"
p "sudo unshare --pid --fork --net --ipc --uts chroot alpine sh"
sudo unshare --pid --fork --net --ipc --uts chroot alpine bash /tmp/demo1.sh

clear

# Do cgroups
pe "cd /sys/fs/cgroup"
pe "sudo mkdir test"

pe "ls test"
pe "cat test/memory.max"

pe "echo 100000 | sudo tee test/memory.max"

cd ~
echo "sudo chroot alpine sh &"
echo "ps -C sh"
echo "export PROCESS_PID=\$(ps -C sh | awk '/sh/{ print \$1 }')"
echo "echo \$PROCESS_PID | sudo tee /sys/fs/cgroup/test/cgroup.procs"
echo "fg"