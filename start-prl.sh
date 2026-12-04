#!/bin/bash
# Suprminer: PRL (Pearl) (NVIDIA cards)
# -a prl follows the pool: it mines the scheme the pool announces.
#
# 1. Replace the address below with your own. 2. Save. 3. Run: ./start-prl.sh
PRL_WALLET="YOUR_PRL_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$PRL_WALLET" = "YOUR_PRL_WALLET_ADDRESS" ]; then
    echo "Edit start-prl.sh: put your PRL address into PRL_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a prl -o stratum+tcp://prl.suprnova.cc:3373 -u "$PRL_WALLET.$WORKER" -p x "$@"
