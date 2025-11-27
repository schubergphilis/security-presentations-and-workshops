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
pe "sudo cat /etc/apparmor.d/vagrant.demos.apparmor.application.sh > application_profile"
pe "vi application_profile"

sudo apparmor_parser -R apparmor_final 1>&2 2>/dev/null
p "sudo apparmor_parser application_profile"
sudo apparmor_parser apparmor_final

pe "docker run --rm -it --security-opt apparmor=/app/application.sh apparmor_demo"

pe "sudo apparmor_status | more"