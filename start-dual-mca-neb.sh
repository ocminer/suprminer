#!/bin/bash
# Suprminer: DUAL: MCA + NEB on one card (NVIDIA cards)
# Both coins are mined at the same time on the same card, half of the card each unless you say otherwise.
# Add --dual-split 70 to give MCA more of the card, or --dual-split 30 to give NEB more.
# The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.
#
# 1. Replace the addresses below with your own. 2. Save. 3. Run: ./start-dual-mca-neb.sh
MCA_WALLET="YOUR_MCA_WALLET_ADDRESS"
NEB_WALLET="YOUR_NEB_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$MCA_WALLET" = "YOUR_MCA_WALLET_ADDRESS" ]; then
    echo "Edit start-dual-mca-neb.sh: put your MCA address into MCA_WALLET, save it and start it again."
    exit 64
fi
if [ "$NEB_WALLET" = "YOUR_NEB_WALLET_ADDRESS" ]; then
    echo "Edit start-dual-mca-neb.sh: put your NEB address, it starts with neb1, into NEB_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u "$MCA_WALLET.$WORKER" -p x -aa neb -oo stratum+tcp://neb.suprnova.cc:7804 -uu "$NEB_WALLET.$WORKER" -pp x "$@"
