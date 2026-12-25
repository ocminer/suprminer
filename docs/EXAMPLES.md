# EXAMPLES: start files and command lines

Standalone Linux and Windows packages include start files for your GPU. Open one with a text editor, replace the wallet address, save it and
start it (Windows: double-click the `.bat`; Linux: `./start-<name>.sh`). The worker name is the computer name.

| What | Windows | Linux | Cards |
|---|---|---|---|
| NEB | `start-neb.bat` | `start-neb.sh` | NVIDIA and AMD |
| PRL (Pearl) | `start-prl.bat` | `start-prl.sh` | NVIDIA |
| Quantus | `start-quantus.bat` | `start-quantus.sh` | NVIDIA and AMD |
| MCA | `start-mca.bat` | `start-mca.sh` | NVIDIA and AMD |
| VIDI | `start-vidi.bat` | `start-vidi.sh` | NVIDIA and AMD |
| Tenrai | `start-tenrai.bat` | `start-tenrai.sh` | NVIDIA and AMD |
| PowMachina (POWM) | `start-powm.bat` | `start-powm.sh` | NVIDIA and AMD |
| QUBIQOIN (QBQ) | `start-qbq.bat` | `start-qbq.sh` | NVIDIA and AMD |
| DUAL: PRL + NEB on one card | `start-dual-prl-neb.bat` | `start-dual-prl-neb.sh` | NVIDIA |
| DUAL: Quantus + NEB on one card | `start-dual-quantus-neb.bat` | `start-dual-quantus-neb.sh` | NVIDIA |
| DUAL: MCA + PRL on one card | `start-dual-mca-prl.bat` | `start-dual-mca-prl.sh` | NVIDIA |
| DUAL: MCA + Quantus on one card | `start-dual-mca-quantus.bat` | `start-dual-mca-quantus.sh` | NVIDIA |
| DUAL: MCA + NEB on one card | `start-dual-mca-neb.bat` | `start-dual-mca-neb.sh` | NVIDIA |

Run these commands from the extracted folder. On Windows, replace `./suprminer-neptune` with `.\suprminer-neptune.exe`.
Replace the wallet addresses and set `rig1` to your worker name.

**NEB** (NVIDIA and AMD cards)

```
./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u YOUR_NEB_WALLET_ADDRESS.rig1 -p x
```

**PRL (Pearl)** (NVIDIA cards)

```
./suprminer-neptune -a prl -o stratum+tcp://prl.suprnova.cc:3373 -u YOUR_PRL_WALLET_ADDRESS.rig1 -p x
```

-a prl follows the pool: it mines the scheme the pool announces.

**Quantus** (NVIDIA and AMD cards)

```
./suprminer-neptune -a quantus -o stratum+tcp://quantus.suprnova.cc:7071 -u YOUR_QUANTUS_WALLET_ADDRESS.rig1 -p x
```

**MCA** (NVIDIA and AMD cards)

```
./suprminer-neptune -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u YOUR_MCA_WALLET_ADDRESS.rig1 -p x
```

**VIDI** (NVIDIA and AMD cards)

```
./suprminer-neptune -a vidi -o stratum+tcp://vidi.suprnova.cc:8422 -u YOUR_VIDI_WALLET_ADDRESS.rig1 -p x
```

Needs cards with at least 10 GB of memory (NVIDIA RTX 30 or newer, AMD RX 6000 or newer). The first start downloads the network's model once (8.7 GB) into the folder vidi-model; --vidi-model DIR puts it elsewhere.

**Tenrai** (NVIDIA and AMD cards)

```
./suprminer-neptune -a tenrai -o stratum2+tls://trai.suprnova.cc:8686 -u YOUR_TENRAI_WALLET_ADDRESS.rig1 -p x
```

The NVIDIA package also supports Pascal cards such as the GTX 1080 Ti. Use the same command. The 2 GiB dataset needs additional free video memory for mining.

**PowMachina (POWM)** (NVIDIA and AMD cards)

```
./suprminer-neptune -a powm -o stratum+tcp://powm.suprnova.cc:7712 -u YOUR_POWM_WALLET_ADDRESS.rig1 -p x
```

This mines PowMachina's GPU lane. The coin's CPU lane is mined with our cpuminer-opt-supr (-a rx/powm), which can run beside it.

**QUBIQOIN (QBQ)** (NVIDIA and AMD cards)

```
./suprminer-neptune -a qbq -o stratum+tcp://qbq.suprnova.cc:8984 -u YOUR_QBQ_WALLET_ADDRESS.rig1 -p x
```

Cards with 4 GB of memory or more. Solo mining: port 8985 instead of 8984.

**DUAL: PRL + NEB on one card** (NVIDIA cards)

```
./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u YOUR_NEB_WALLET_ADDRESS.rig1 -p x -aa prlold -oo stratum+tcp://prl.suprnova.cc:3373 -uu YOUR_PRL_WALLET_ADDRESS.rig1 -pp x
```

The two coins take turns on the card, half of the time each unless you say otherwise. Add --dual-split 70 to give NEB (the first coin) 70 % of the card, or --dual-split 30 to give PRL more. The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.

**DUAL: Quantus + NEB on one card** (NVIDIA cards)

```
./suprminer-neptune -a quantus -o stratum+tcp://quantus.suprnova.cc:7071 -u YOUR_QUANTUS_WALLET_ADDRESS.rig1 -p x -aa neb -oo stratum+tcp://neb.suprnova.cc:7804 -uu YOUR_NEB_WALLET_ADDRESS.rig1 -pp x
```

The two coins take turns on the card, half of the time each unless you say otherwise. Add --dual-split 70 to give Quantus (the first coin) 70 % of the card, or --dual-split 30 to give NEB more. The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.

**DUAL: MCA + PRL on one card** (NVIDIA cards)

```
./suprminer-neptune -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u YOUR_MCA_WALLET_ADDRESS.rig1 -p x -aa prlold -oo stratum+tcp://prl.suprnova.cc:3373 -uu YOUR_PRL_WALLET_ADDRESS.rig1 -pp x
```

Both coins are mined at the same time on the same card. The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.

**DUAL: MCA + Quantus on one card** (NVIDIA cards)

```
./suprminer-neptune -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u YOUR_MCA_WALLET_ADDRESS.rig1 -p x -aa quantus -oo stratum+tcp://quantus.suprnova.cc:7071 -uu YOUR_QUANTUS_WALLET_ADDRESS.rig1 -pp x
```

Both coins are mined at the same time on the same card. MCA takes 75 % of the card unless you say otherwise. Add --dual-split 90 to give MCA nearly the whole card, or --dual-split 50 to give Quantus more. The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.

**DUAL: MCA + NEB on one card** (NVIDIA cards)

```
./suprminer-neptune -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u YOUR_MCA_WALLET_ADDRESS.rig1 -p x -aa neb -oo stratum+tcp://neb.suprnova.cc:7804 -uu YOUR_NEB_WALLET_ADDRESS.rig1 -pp x
```

Both coins are mined at the same time on the same card, half of the card each unless you say otherwise. Add --dual-split 70 to give MCA more of the card, or --dual-split 30 to give NEB more. The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake.

## Dual mining: the rule that trips people up

One miner process, two coins: the FIRST coin uses `-a -o -u -p`, the SECOND coin uses the same letters doubled:
`-aa -oo -uu -pp`. If `-u` appears twice the miner stops with a message about two users: change the second one to `-uu`.
Dual mining needs an NVIDIA card.

## Dual mining: dividing the card and getting the best speed

Any two of NEB, PRL, Quantus, MCA and NOID can share a card. You decide how much of the card each one gets with ONE option:

`--dual-split <percent>` is the share of the card for the FIRST coin (`-a`); the second coin (`-aa`) gets
the rest. Allowed: 10 to 90. `--dual-split 80` favours the first coin, `--dual-split 20` the second.

```
./suprminer-neptune -a quantus -o stratum+tcp://quantus.suprnova.cc:7071 -u YOUR_QUANTUS_WALLET_ADDRESS.rig1 -p x -aa neb -oo stratum+tcp://neb.suprnova.cc:7804 -uu YOUR_NEB_WALLET_ADDRESS.rig1 -pp x --dual-split 70
```

Here Quantus is the first coin and gets 70 % of the card, NEB 30 %. The order matters: with `-a neb ... -aa quantus` the same
`--dual-split 70` gives 70 % to NEB.

**Pairs without MCA (Quantus + NEB, NEB + PRL, PRL + Quantus, and NOID with any of them)** take turns: each coin has the whole card for its share
of the time, so each reaches about its share of the rate it has alone. Measured on an RTX 5090 at 600 W (percent of the solo rate):

| Pair | Share for the first coin | First coin | Second coin |
|---|---|---|---|
| Quantus + NEB | 30 % | 30 % | 65 % |
| Quantus + NEB | 50 % (default) | 50 % | 47 % |
| Quantus + NEB | 70 % | 70 % | 26 % |
| PRL + Quantus | 50 % (default) | 51 % | 44 % |
| PRL + Quantus | 70 % | 70 % | 24 % |
| NEB + PRL | 50 % (default) | 47 % | 50 % |
| NOID + NEB | 50 % (default) | 50 % | 46 % |
| NOID + NEB | 70 % | 70 % | 27 % |
| Quantus + NOID | 50 % (default) | 50 % | 50 % |
| PRL + NOID | 50 % (default) | 47 % | 43 % |

This is how NEB is dual mined after its hard fork (block 30420). Every NEB job needs the card now, so the old
switches `--neb-tess-only` and `--prl-neb-tess-autoswitch` are replaced by `--dual-split` in a pair. The rate lines
of the two coins go up and down as they take turns; judge by the average over a few minutes or by the pool.

**Pairs with MCA (MCA + Quantus, MCA + NEB, MCA + PRL)** divide the card's memory and run at the same time.

**Without the option** the miner uses a default for the pair:

| Pair | Default | Why |
|---|---|---|
| MCA + Quantus | MCA 75 %, Quantus the rest | Quantus needs almost no card memory, MCA needs a lot |
| Quantus + NEB, NEB + PRL, PRL + Quantus, NOID with any of them | half each | the coins take turns |
| MCA + NEB | half each | both need card memory |
| MCA + PRL | half each | both need card memory |

**What to expect.** The two coins share one card and one power limit, so both together never reach 100 % + 100 %.
They also do not lose in the same proportion. Measured on an RTX 5090 at 600 W (percent of the rate each coin
reaches alone on the card):

| Pair | Share for MCA | MCA | Other coin |
|---|---|---|---|
| MCA + Quantus | 20 % | 24 % | 81 % |
| MCA + Quantus | 50 % | 59 % | 57 % |
| MCA + Quantus | 75 % (default) | 85 % | 37 % |
| MCA + Quantus | 90 % | 98 % | 26 % |
| MCA + NEB | 25 % | 29 % | 56 % |
| MCA + NEB | 50 % (default) | 53 % | 48 % |
| MCA + NEB | 75 % | 80 % | 30 % |

The NEB rows are for the jobs NEB sends from block 30420 on.

**How to find your best setting.**

1. Start the pair without `--dual-split` and let it run for five minutes. The miner prints one rate line per coin.
2. Work out what each coin earns per day at that rate (a mining calculator or the pool's statistics page) and add the two.
3. Restart with a share that favours the coin that earns more per percent of the card, for example `--dual-split 90`,
   and compare the sum. Two or three tries are enough; the table above shows where the rates go.
4. Keep the board power limit at the value you use for one coin: both coins together fill it.

**Good to know.**

- NEB needs about 8 to 10 GB of card memory for its tables. The table was measured on a 32 GB card. On a card with
  16 GB or less give MCA a smaller share (`--dual-split 30` with MCA first) and check that NEB reaches a normal rate.
- `--dual-mca-vram <percent>` is the same setting written from MCA's side (MCA's share whatever the order).
  Use one of the two, not both.
- `--dual-neb-batch <nonces>` limits NEB's batches in a pair. Beside MCA you do not need it: NEB runs with its
  normal batches there, which is faster.
- NEB hard fork (block 30420): there are no TESS-only blocks any more. In a pair the options `--neb-tess-only` and
  `--prl-neb-tess-autoswitch` now do the same as no option: the two coins share the card by `--dual-split`.

## Useful options

- `-d 0,1` selects cards (default: all).
- `--power-limit 250,250` sets the board power limit in watts per card (needs administrator / root rights).
- `--api-port 4068` changes the port of the statistics API.
- `./suprminer-neptune --help` lists all options.
