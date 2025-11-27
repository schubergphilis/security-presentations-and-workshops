#!/bin/bash

########################
# include the magic
########################
. /vagrant/tools/demo-magic.sh -d

# hide the evidence
clear

# Commands here
# More information: https://documentation.suse.com/sles/12-SP5/html/SLES-all/cha-apparmor-profiles.html

cd /vagrant/demos/apparmor
pe "sudo apparmor_status | more"
pe "more application.sh"

# Build and run application
pe "docker build -t apparmor_demo ."
pe "docker run --rm -it apparmor_demo"

pe "sudo aa-easyprof /app/application.sh > application_profile"
pe "more application_profile"

sudo apparmor_parser -R application_profile 2>/dev/null
sudo rm /etc/apparmor.d/vagrant.demos.apparmor.application.sh 1>&2 2>/dev/null
sudo service apparmor reload 1>&2 2>/dev/null

pe "sudo apparmor_parser application_profile"
pe "docker run --rm -it --security-opt apparmor=/app/application.sh apparmor_demo"
pe "sudo apparmor_parser -R application_profile"


p "NOTE: sudo aa-genprof application.sh &"
p "NOTE: ./application.sh"
p "NOTE: fg"

