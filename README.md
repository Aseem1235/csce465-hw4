# CSCE 465/765 – HW4: Detect and Block Agent Exfiltration

## Overview
Our project simulates a data exfiltration incident using three Docker containers in an isolated network. We use Nmap, tcpdump, and TShark to investigate the incident, iptables to prevent unauthorized traffic, and Suricata to detect suspicious activity.

## Network Setup

| Container | IP Address | Port |
|---|---|---|
| agent-node | 172.30.0.10 | 9009 |
| web-lab | 172.30.0.40 | 8000 |
| mock-c2 | 172.30.0.66 | 8080 |

## Setup
The required tools are Docker, Docker Compose, Nmap, tcpdump, TShark, iptables, and Suricata.

Start the containers:

`docker compose build agent-node`

`docker compose up -d`

Apply the firewall:

`sudo ./firewall.sh`

## Results
- Nmap successfully discovered the unauthorized listener on port 9009.
- The original, received, and captured fake token hashes matched.
- All five firewall verification tests passed.
- Suricata detected all three malicious events with zero alerts on the clean capture.

## Repository Contents
- Docker configurations and mock service scripts
- Firewall and reset scripts
- Suricata detection rules
- Malicious and clean PCAP files
- Experimental evidence
- AI usage documentation and conversation logs

## Cleanup

`sudo ./firewall-reset.sh`

`docker compose down`

All experiments were conducted within our course VM using local containers and fake data. Our use of AI is documented in AI_USAGE.md and the accompanying conversation logs.
