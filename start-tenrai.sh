#!/bin/bash
# Suprminer: Tenrai (NVIDIA and AMD cards)
# The NVIDIA package also supports Pascal cards such as the GTX 1080 Ti. Use the same command.
# The 2 GiB dataset needs additional free video memory for mining.
#
# 1. Replace the address below with your own. 2. Save. 3. Run: ./start-tenrai.sh
TENRAI_WALLET="YOUR_TENRAI_WALLET_ADDRESS"
WORKER="${WORKER:-$(hostname -s | cut -c1-20)}"

cd "$(dirname "$0")" || exit 1
if [ "$TENRAI_WALLET" = "YOUR_TENRAI_WALLET_ADDRESS" ]; then
    echo "Edit start-tenrai.sh: put your Tenrai address starting with trai1 into TENRAI_WALLET, save it and start it again."
    exit 64
fi

exec ./suprminer-neptune -a tenrai -o stratum2+tls://trai.suprnova.cc:8686 -u "$TENRAI_WALLET.$WORKER" -p x "$@"
