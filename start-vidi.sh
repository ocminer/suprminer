#!/bin/bash
# Suprminer: VIDI (NVIDIA and AMD cards)
# Needs cards with at least 10 GB of memory (NVIDIA RTX 30 or newer, AMD RX 6000 or newer).
# The first start downloads the network's model once (8.7 GB) into the folder vidi-model; --vidi-model DIR puts it elsewhere.
#
# 1. Replace the address below with your own. 2. Save. 3. Run: ./start-vidi.sh
VIDI_WALLET="YOUR_VIDI_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$VIDI_WALLET" = "YOUR_VIDI_WALLET_ADDRESS" ]; then
    echo "Edit start-vidi.sh: put your VIDI address, it starts with vidi1, into VIDI_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a vidi -o stratum+tcp://vidi.suprnova.cc:8422 -u "$VIDI_WALLET.$WORKER" -p x "$@"
