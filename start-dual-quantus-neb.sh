#!/bin/bash
# Suprminer: DUAL: Quantus + NEB on one card (NVIDIA cards)
# The two coins take turns on the card, half of the time each unless you say otherwise.
# Add --dual-split 70 to give Quantus (the first coin) 70 % of the card, or --dual-split 30 to give NEB more.
# The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.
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

exec ./suprminer-neptune -a quantus -o stratum+tcp://quantus.suprnova.cc:7071 -u "$QUANTUS_WALLET.$WORKER" -p x -aa neb -oo stratum+tcp://neb.suprnova.cc:7804 -uu "$NEB_WALLET.$WORKER" -pp x "$@"
