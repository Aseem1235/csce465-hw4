#!/bin/bash
set -euo pipefail

while iptables -C DOCKER-USER -j HW4-EGRESS 2>/dev/null; do
    iptables -D DOCKER-USER -j HW4-EGRESS
done

if iptables -L HW4-EGRESS -n >/dev/null 2>&1; then
    iptables -F HW4-EGRESS
    iptables -X HW4-EGRESS
fi
