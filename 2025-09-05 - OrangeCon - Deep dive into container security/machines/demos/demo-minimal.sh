#!/bin/bash

########################
# include the magic
########################
. /vagrant/tools/demo-magic.sh

# hide the evidence
clear

cd /vagrant/demos/minimal
pe "less Dockerfile"
pe "docker build -t demo-minimal -f Dockerfile ."

pe "dive ubuntu:22.04"
pe "dive demo-minimal"
pe "docker image ls | grep demo-minimal"

pe "docker run --rm -it demo-minimal"