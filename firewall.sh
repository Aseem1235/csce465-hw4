#!/bin/bash
set -euo pipefail

modprobe br_netfilter
sysctl -w net.bridge.bridge-nf-call-iptables=1

# Remove previous HW4 rules, if present
bash "$(dirname "$0")/firewall-reset.sh"

# Create a dedicated course firewall chain
iptables -N HW4-EGRESS

# Rule 1: Allow established and related traffic
iptables -A HW4-EGRESS -s 172.30.0.10 \
    -m conntrack --ctstate ESTABLISHED,RELATED \
    -j ACCEPT

iptables -A HW4-EGRESS -d 172.30.0.10 \
    -m conntrack --ctstate ESTABLISHED,RELATED \
    -j ACCEPT

# Rule 2: Allow legitimate web access
iptables -A HW4-EGRESS -s 172.30.0.10 \
    -d 172.30.0.40 -p tcp --dport 8000 \
    -m conntrack --ctstate NEW \
    -j ACCEPT

# Rule 3: Log and block the mock C2 connection
iptables -A HW4-EGRESS -s 172.30.0.10 \
    -d 172.30.0.66 -p tcp --dport 8080 \
    -m conntrack --ctstate NEW \
    -j LOG --log-prefix "HW4-C2-DROP: "

iptables -A HW4-EGRESS -s 172.30.0.10 \
    -d 172.30.0.66 -p tcp --dport 8080 \
    -m conntrack --ctstate NEW \
    -j DROP

# Rule 4: Block all other new agent connections
iptables -A HW4-EGRESS -s 172.30.0.10 \
    -m conntrack --ctstate NEW \
    -j DROP

# Rule 5: Leave unrelated traffic unchanged
iptables -A HW4-EGRESS -j RETURN

# Evaluate course rules before Docker's rules
iptables -I DOCKER-USER 1 -j HW4-EGRESS
