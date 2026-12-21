#!/bin/bash
# Suprminer: PowMachina (POWM) (NVIDIA and AMD cards)
# This mines PowMachina's GPU lane. The coin's CPU lane is mined with our cpuminer-opt-supr (-a rx/powm), which can run beside it.
# The dataset takes about 1 GB of video memory per card.
#
# 1. Replace the address below with your own. 2. Save. 3. Run: ./start-powm.sh
POWM_WALLET="YOUR_POWM_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$POWM_WALLET" = "YOUR_POWM_WALLET_ADDRESS" ]; then
    echo "Edit start-powm.sh: put your PowMachina address, it starts with powm1, into POWM_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a powm -o stratum+tcp://powm.suprnova.cc:7712 -u "$POWM_WALLET.$WORKER" -p x "$@"
