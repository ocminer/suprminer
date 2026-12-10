#!/bin/bash
# Suprminer: DUAL: MCA + Quantus on one card (NVIDIA cards)
# Both coins are mined at the same time on the same card. MCA takes 75 % of the card unless you say otherwise.
# Add --dual-split 90 to give MCA nearly the whole card, or --dual-split 50 to give Quantus more.
# The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.
#
# 1. Replace the addresses below with your own. 2. Save. 3. Run: ./start-dual-mca-quantus.sh
MCA_WALLET="YOUR_MCA_WALLET_ADDRESS"
QUANTUS_WALLET="YOUR_QUANTUS_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$MCA_WALLET" = "YOUR_MCA_WALLET_ADDRESS" ]; then
    echo "Edit start-dual-mca-quantus.sh: put your MCA address into MCA_WALLET, save it and start it again."
    exit 64
fi
if [ "$QUANTUS_WALLET" = "YOUR_QUANTUS_WALLET_ADDRESS" ]; then
    echo "Edit start-dual-mca-quantus.sh: put your Quantus address into QUANTUS_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u "$MCA_WALLET.$WORKER" -p x -aa quantus -oo stratum+tcp://quantus.suprnova.cc:7071 -uu "$QUANTUS_WALLET.$WORKER" -pp x "$@"
