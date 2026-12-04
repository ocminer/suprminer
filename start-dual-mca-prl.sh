#!/bin/bash
# Suprminer: DUAL: MCA + PRL on one card (NVIDIA cards)
# Both coins are mined at the same time on the same card.
# The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.
#
# 1. Replace the addresses below with your own. 2. Save. 3. Run: ./start-dual-mca-prl.sh
MCA_WALLET="YOUR_MCA_WALLET_ADDRESS"
PRL_WALLET="YOUR_PRL_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$MCA_WALLET" = "YOUR_MCA_WALLET_ADDRESS" ]; then
    echo "Edit start-dual-mca-prl.sh: put your MCA address into MCA_WALLET, save it and start it again."
    exit 64
fi
if [ "$PRL_WALLET" = "YOUR_PRL_WALLET_ADDRESS" ]; then
    echo "Edit start-dual-mca-prl.sh: put your PRL address into PRL_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u "$MCA_WALLET.$WORKER" -p x -aa prlold -oo stratum+tcp://prl.suprnova.cc:3373 -uu "$PRL_WALLET.$WORKER" -pp x "$@"
