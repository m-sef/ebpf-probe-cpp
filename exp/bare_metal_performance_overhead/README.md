# Bare Metal Performance Overhead

Observing the performance overhead of running and not running eBPF Probe alongside a Memcached server, using Mutilate as a workload generator.

## Notes

| Node | IP | OS | Node Type | Description
| :- | :- | :- | :- | :- |
| master | 10.10.1.4 | Ubuntu 24.04 | CloudLab c220g2 | Mutilate Leader |
| worker0 | 10.10.1.1 | Ubuntu 24.04 | CloudLab c220g2 | Memcached Server|
| worker1 | 10.10.1.2 | Ubuntu 24.04 | CloudLab c220g2 | Mutilate Agent 1 |
| worker2 | 10.10.1.3 | Ubuntu 24.04 | CloudLab c220g2 | Mutilate Agent 2 |

__Hyperthreading and Turbo Boost is disabled on all nodes__

__CPU Governer is set "performance" on all nodes__

__Intentionally disable irqbalance if it is not already__

## Setup

### master
```bash
cd /local/
git clone https://github.com/m-sef/mutilate.git
cd mutilate/
sudo apt install -y libevent-dev gengetopt libzmq3-dev scons
scons

# Load key, value pairs on Memcached server
sudo docker exec ${CONTAINER_NAME} taskset -c 0 mutilate -vv --binary -s 10.10.1.1:11211 --loadonly -K fb_key -V fb_value

# Run mutilate workload
sudo docker exec ${CONTAINER_NAME} taskset -c 0 mutilate --binary -s 10.10.1.1:11211 --noload --agent={10.10.1.2,10.10.1.3} --threads=1 --keysize=fb_key --valuesize=fb_value --iadist=fb_ia --update=0.25 --depth=128 --measure_connections=32 --qps=100000 --time=30
```

### worker0
```bash
# Download Memcached, disable service so that it can be run manually
sudo apt-get install -y memcached
sudo systemctl disable memcached
sudo systemctl stop memcached

# Build eBPF Probe
cd /local/
git clone https://github.com/m-sef/ebpf-probe-cpp.git
cd ebpf-probe-cpp/
sudo ./scripts/install_dependencies.sh
mkdir build
cd build
cmake ..
make -j

# Run eBPF Probe on the node's main interface and set sample frequency to 6000 times a second
sudo ./build/ebpf_probe --interface=${WORKER0_IF} --frequency=6000
```

### worker1 & worker2
```bash
cd /local/
git clone https://github.com/m-sef/mutilate.git
cd mutilate/
sudo apt install -y libevent-dev gengetopt libzmq3-dev scons
scons
```