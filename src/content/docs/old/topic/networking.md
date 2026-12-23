---
title: networking
---

# networking

## useful links

https://dns.google
https://ipinfo.io
https://checkip.amazonaws.com/
https://www.submarinecablemap.com/country/vietnam

### Models comparison

| OSI model      | TCP/IP           | Protocols                       | Packet             |
| -------------- | ---------------- | ------------------------------- | ------------------ |
| 7 Application  | Application      | HTTP, SMTP, FTP, DNS, SSH, MQTT | Messages           |
| 6 Presentation |                  |                                 |                    |
| 5 Session      |                  | TLS/SSL                         |                    |
| 4 Transport    | Transport        | TCP/UDP                         | Segments/Datagrams |
| 3 Network      | Internet/Network | IP, routing protocols           | Packets            |
| 2 Data Link    | Link             | Ethernet, WiFi, Tunnels, MAC    | Frames             |
| 1 Physical     |                  |                                 | Bits               |

Layers function:

- Application layer: providing process-to-process data exchange for applications.
- Transport layer: handling host-to-host communication.
- Internet layer: providing internetworking between independent networks.
- Link layer: containing communication methods for data that remains within a single network segment (link).

### Network address translation (NAT)

Give the guest operating system access to external Ethernet network connection using the host's IP address.

- The NAT service works in a similar way to a home router, grouping the systems using it into a network and preventing systems outside of this network from directly accessing systems inside it, but letting systems inside communicate with each other and with systems outside using TCP and UDP over IPv4 and IPv6.
- NAT is useful when the number of IP addresses is limited or the host system is connected to the network through a non-Ethernet adapter. NAT causes some performance loss.

### Bridged networking

Give the guest operating system direct access to an externet Ethernet network. The guest must have its own IP address on the external network. Can set up routing or bridging between guest and rest of the network.

## Reserved IP addresses

[Reserved IP addresses](https://en.wikipedia.org/wiki/Reserved_IP_addresses)

```sh
# 0.0.0.0/8: Default addresses
10.0.0.0/8: Private addresses
# 127.0.0.0/8: Loopback addresses
169.254.0.0/16: Link-local addresses
172.16.0.0/12: Private addresses
192.168.0.0/16: Private addresses
# 224.0.0.0/4: Multicast addresses
# 240.0.0.0/4: Reserved addresses
```
