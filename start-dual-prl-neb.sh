#!/bin/bash
# Suprminer: DUAL: PRL + NEB on one card (NVIDIA cards)
# The card mines PRL and switches completely to NEB for every NEB TESS block, then back.
# The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.
# From the NEB hard fork (block 30420, about 9 December 2026) NEB needs the card for every block: the switch
# turns itself off and NEB keeps the card. Use start-dual-mca-prl or one coin per card after the fork.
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

exec ./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u "$NEB_WALLET.$WORKER" -p x -aa prlold -oo stratum+tcp://prl.suprnova.cc:3373 -uu "$PRL_WALLET.$WORKER" -pp x --prl-neb-tess-autoswitch "$@"
