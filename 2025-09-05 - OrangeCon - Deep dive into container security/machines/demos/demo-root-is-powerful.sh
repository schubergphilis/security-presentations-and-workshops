#!/bin/bash

########################
# include the magic
########################
. /vagrant/tools/demo-magic.sh -d

# hide the evidence
clear

# Commands here

# -- Running as root
pe "for i in \$(seq 1 2); do docker run --rm -d ubuntu sleep 20; done"
pe "ps u -C sleep"

pe "for i in \$(seq 1 2); do podman run --rm -d ubuntu sleep 40; done"
pe "ps u -C sleep"

pe "docker run --rm -it -v /:/host ubuntu bash"

pe "podman run --rm -it -v /:/host ubuntu bash"

# -- Access environment values
pe "docker run --rm -it -e SECRET_KEY=NotPassword1 ubuntu bash"
pe "docker run --rm -d -e SECRET_KEY=NotPassword1 ubuntu sleep 300"
pe "ps -C sleep 300"
pid=`ps -C sleep 300 | awk '/sleep/{ print $1 }'`
pe "ls -lah /proc/$pid/"
pe "cat /proc/$pid/environ"
pe "sudo cat /proc/$pid/environ"


# -- Access mount points
docker secret rm SECRET_KEY >/dev/null 2>&1
pe "echo "NotPassword1" | docker secret create SECRET_KEY -"

docker service rm SecureServer >/dev/null 2>&1
pe "docker service create --name SecureServer --secret SECRET_KEY redis:alpine"

pe "docker ps"
service_id=`docker ps | awk '/redis:alpine/{ print $1 }'`
pe "docker exec -it $service_id sh"

pe "findmnt -t tmpfs"
mount_path=`findmnt -t tmpfs | grep $service_id | cut -d" " -f1`
pe "ls -lah $mount_path"
pe "sudo ls -lah $mount_path"
pe "sudo sh -c 'grep -H \"\" $mount_path/*'"