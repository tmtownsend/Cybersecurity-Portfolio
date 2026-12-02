# Wireshark Traffic Analysis

## Overview

I completed this academic lab for CSCI 5362 Ethical Hacking in July 2026. I captured and analyzed traffic between Kali Linux and a Metasploitable virtual machine in an authorized virtual lab.

## Objective

Practice capturing network traffic, isolating communication between two systems, and interpreting HTTP and TCP activity.

## Tools and Environment

- Wireshark
- tcpdump
- Kali Linux: 192.168.1.101
- Metasploitable: 192.168.1.100

## Activities Completed

1. Identified the IP addresses of both virtual machines.
2. Captured HTTP traffic while accessing the Metasploitable web server.
3. Applied source and destination IP display filters.
4. Used Follow TCP Stream to inspect the HTTP conversation.
5. Captured traffic with tcpdump and opened the saved capture in Wireshark.
6. Identified HTTP, TCP, IP addresses, and Ethernet MAC addresses in the captured traffic.

## Display Filters

Traffic sent to the lab target:

`ip.dst == 192.168.1.100`

Traffic sent from the lab target:

`ip.src == 192.168.1.100`

Traffic traveling in either direction involving the target:

`ip.src == 192.168.1.100 || ip.dst == 192.168.1.100`

## Findings and Lessons Learned

- HTTP application content was readable in the captured TCP stream.
- Source and destination filters helped isolate relevant traffic.
- Packet details connected application, transport, network, and data link layer information.
- tcpdump supported command-line capture, while Wireshark provided a graphical interface for detailed analysis.

## Security Relevance

These exercises developed foundational packet analysis skills useful for network troubleshooting and security investigations. This was a controlled academic exercise, not a production incident investigation.

## Evidence
### Destination IP Filter
Shows traffic directed to the Metasploitable lab target.

![Destination IP filter](destination-filter.png)

### HTTP Conversation
Follow TCP Stream shows the HTTP request and server response in readable text.

![HTTP TCP stream](http-tcp-stream.png)

### Captured Traffic
Shows TCP and HTTP packets exchanged between the two lab systems.

![Captured network traffic](tcp-capture.png)
