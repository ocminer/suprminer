#!/bin/bash
# Suprminer: QUBIQOIN (QBQ) (NVIDIA and AMD cards)
# Cards with 4 GB of memory or more. Solo mining: port 8985 instead of 8984.
#
# 1. Replace the address below with your own. 2. Save. 3. Run: ./start-qbq.sh
QBQ_WALLET="YOUR_QBQ_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$QBQ_WALLET" = "YOUR_QBQ_WALLET_ADDRESS" ]; then
    echo "Edit start-qbq.sh: put your QUBIQOIN address, it starts with qbq1, into QBQ_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a qbq -o stratum+tcp://qbq.suprnova.cc:8984 -u "$QBQ_WALLET.$WORKER" -p x "$@"
