#!/usr/bin/env bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

LEADER=slmoore@apt096.apt.emulab.net
MEMCACHED=slmoore@apt104.apt.emulab.net
AGENT1=slmoore@apt095.apt.emulab.net
AGENT2=slmoore@apt120.apt.emulab.net

scp $LEADER:/tmp/leader.log $SCRIPT_DIR/results/
scp $MEMCACHED:/tmp/summary.log $SCRIPT_DIR/results/
scp $AGENT1:/tmp/agent1.log $SCRIPT_DIR/results/
scp $AGENT2:/tmp/agent2.log $SCRIPT_DIR/results/

exit 0