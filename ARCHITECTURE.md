# Architecture

eBPF Probe consist of a single user-space loader with 4 significant components:

* [DataBPF](src/data_bpf.cpp), the "Probe", responsible for attaching the 'xdp_ingress', 'tcx_egress' and 'timer' programs of [data.bpf.c](src/bpf/data.bpf.c) to the XDP, TCX, and perf_event hooks respectively.
* [CPUIteratorBPF](src/iterator/cpu_iterator_bpf.cpp), owns a [cpu_iter.bpf.c](src/bpf/cpu_iter.bpf.c) BPF program, and is responsible for loading and pinning it to `/sys/fs/bpf/ebpf_probe/cpu*/summary`.
* [InterfaceIteratorBPF](src/iterator/interface_iterator_bpf.cpp), owns a [interface_iter.bpf.c](src/bpf/interface_iter.bpf.c) BPF program, and is responsible for loading and pinning it to `/sys/fs/bpf/ebpf_probe/cpu*/$INTERFACE_NAME`.
* [RAPLIteratorBPF](src/iterator/rapl_iterator_bpf.cpp), owns a [rapl_iterator.bpf.c](src/bpf/rapl_iter.bpf.c) BPF program and is responsible for loading and pinning it to `/sys/fs/bpf/ebpf_probe/rapl/$DOMAIN_NAME`.

and 4 seperate BPF programs:

* [data.bpf.c](src/bpf/data.bpf.c), drives data collection and stores data in shared BPF maps used by all of the BPF programs.
* [cpu_iter.bpf.c](src/bpf/cpu_iter.bpf.c), formats output when `/sys/fs/bpf/ebpf_probe/cpu*/summary` is read.
* [interface_iter.bpf.c](src/bpf/interface_iter.bpf.c), formats output when `/sys/fs/bpf/ebpf_probe/cpu*/$INTERFACE_NAME` is read.
* [rapl_iterator.bpf.c](src/bpf/rapl_iter.bpf.c), formats output when `/sys/fs/bpf/ebpf_probe/rapl/$DOMAIN_NAME` is read.

## Anticipated Problems

* Only one instance of eBPF Probe is intended to exist on a system at a time, and if any new interfaces became available (specifically for the case of Docker/Kubernetes virtual interfaces), monitoring those interfaces would require restarting eBPF Probe.

* [EventIteratorBPF](src/iterator/event_iterator_bpf.cpp) and [event_iter.bpf.c](src/bpf/event_iter.bpf.c) are currently unimplemented (dead code). As of now, the available perf_events are hardcoded to be instructions, cpu-cycles, ref-cycles, and cache-misses.
