#!/usr/bin/env bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

LEADER=slmoore@c220g2-011110.wisc.cloudlab.us
MEMCACHED=slmoore@c220g2-011105.wisc.cloudlab.us
AGENT1=slmoore@c220g2-011112.wisc.cloudlab.us
AGENT2=slmoore@c220g2-011102.wisc.cloudlab.us
AGENT3=slmoore@c220g2-011116.wisc.cloudlab.us

scp $LEADER:/tmp/leader.log $SCRIPT_DIR/results/
scp $MEMCACHED:/tmp/summary.log $SCRIPT_DIR/results/
scp $AGENT1:/tmp/agent1.log $SCRIPT_DIR/results/
scp $AGENT2:/tmp/agent2.log $SCRIPT_DIR/results/
scp $AGENT3:/tmp/agent3.log $SCRIPT_DIR/results/

exit 0