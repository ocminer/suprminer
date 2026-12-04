#!/bin/bash
# Suprminer: NEB (NVIDIA and AMD cards)
#
# 1. Replace the address below with your own. 2. Save. 3. Run: ./start-neb.sh
NEB_WALLET="YOUR_NEB_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$NEB_WALLET" = "YOUR_NEB_WALLET_ADDRESS" ]; then
    echo "Edit start-neb.sh: put your NEB address, it starts with neb1, into NEB_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u "$NEB_WALLET.$WORKER" -p x "$@"
