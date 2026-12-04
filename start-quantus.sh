#!/bin/bash
# Suprminer: Quantus (NVIDIA and AMD cards)
#
# 1. Replace the address below with your own. 2. Save. 3. Run: ./start-quantus.sh
QUANTUS_WALLET="YOUR_QUANTUS_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$QUANTUS_WALLET" = "YOUR_QUANTUS_WALLET_ADDRESS" ]; then
    echo "Edit start-quantus.sh: put your Quantus address into QUANTUS_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a quantus -o stratum+tcp://quantus.suprnova.cc:7071 -u "$QUANTUS_WALLET.$WORKER" -p x "$@"
