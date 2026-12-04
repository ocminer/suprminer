#!/bin/bash
# Suprminer: DUAL: Quantus + NEB on one card (NVIDIA cards)
# The card mines Quantus and switches completely to NEB for every NEB TESS block, then back.
# The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.
# From the NEB hard fork (block 30420, about 9 December 2026) NEB needs the card for every block: the switch
# turns itself off and NEB keeps the card.
#
# 1. Replace the addresses below with your own. 2. Save. 3. Run: ./start-dual-quantus-neb.sh
QUANTUS_WALLET="YOUR_QUANTUS_WALLET_ADDRESS"
NEB_WALLET="YOUR_NEB_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$QUANTUS_WALLET" = "YOUR_QUANTUS_WALLET_ADDRESS" ]; then
    echo "Edit start-dual-quantus-neb.sh: put your Quantus address into QUANTUS_WALLET, save it and start it again."
    exit 64
fi
if [ "$NEB_WALLET" = "YOUR_NEB_WALLET_ADDRESS" ]; then
    echo "Edit start-dual-quantus-neb.sh: put your NEB address, it starts with neb1, into NEB_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a quantus -o stratum+tcp://quantus.suprnova.cc:7071 -u "$QUANTUS_WALLET.$WORKER" -p x -aa neb -oo stratum+tcp://neb.suprnova.cc:7804 -uu "$NEB_WALLET.$WORKER" -pp x --neb-tess-only "$@"
