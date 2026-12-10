#!/bin/bash
# Suprminer: DUAL: PRL + NEB on one card (NVIDIA cards)
# The two coins take turns on the card, half of the time each unless you say otherwise.
# Add --dual-split 70 to give NEB (the first coin) 70 % of the card, or --dual-split 30 to give PRL more.
# The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.
#
# 1. Replace the addresses below with your own. 2. Save. 3. Run: ./start-dual-prl-neb.sh
NEB_WALLET="YOUR_NEB_WALLET_ADDRESS"
PRL_WALLET="YOUR_PRL_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$NEB_WALLET" = "YOUR_NEB_WALLET_ADDRESS" ]; then
    echo "Edit start-dual-prl-neb.sh: put your NEB address, it starts with neb1, into NEB_WALLET, save it and start it again."
    exit 64
fi
if [ "$PRL_WALLET" = "YOUR_PRL_WALLET_ADDRESS" ]; then
    echo "Edit start-dual-prl-neb.sh: put your PRL address into PRL_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u "$NEB_WALLET.$WORKER" -p x -aa prlold -oo stratum+tcp://prl.suprnova.cc:3373 -uu "$PRL_WALLET.$WORKER" -pp x "$@"
