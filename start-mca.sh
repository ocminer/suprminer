#!/bin/bash
# Suprminer: MCA (NVIDIA and AMD cards)
#
# 1. Replace the address below with your own. 2. Save. 3. Run: ./start-mca.sh
MCA_WALLET="YOUR_MCA_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$MCA_WALLET" = "YOUR_MCA_WALLET_ADDRESS" ]; then
    echo "Edit start-mca.sh: put your MCA address into MCA_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u "$MCA_WALLET.$WORKER" -p x "$@"
