# EXAMPLES: start files and command lines

Standalone Linux and Windows packages include start files for your GPU. Open one with a text editor, replace the wallet address, save it and
start it (Windows: double-click the `.bat`; Linux: `./start-<name>.sh`). The worker name is the computer name.

| What | Windows | Linux | Cards |
|---|---|---|---|
| NEB | `start-neb.bat` | `start-neb.sh` | NVIDIA and AMD |
| PRL (Pearl) | `start-prl.bat` | `start-prl.sh` | NVIDIA |
| Quantus | `start-quantus.bat` | `start-quantus.sh` | NVIDIA and AMD |
| MCA | `start-mca.bat` | `start-mca.sh` | NVIDIA and AMD |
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

**DUAL: PRL + NEB on one card** (NVIDIA cards)

```
./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u YOUR_NEB_WALLET_ADDRESS.rig1 -p x -aa prlold -oo stratum+tcp://prl.suprnova.cc:3373 -uu YOUR_PRL_WALLET_ADDRESS.rig1 -pp x --prl-neb-tess-autoswitch
```

The card mines PRL and switches completely to NEB for every NEB TESS block, then back. The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake. From the NEB hard fork (block 30420, about 9 December 2026) NEB needs the card for every block: the switch turns itself off and NEB keeps the card. Use start-dual-mca-prl or one coin per card after the fork.

**DUAL: Quantus + NEB on one card** (NVIDIA cards)

```
./suprminer-neptune -a quantus -o stratum+tcp://quantus.suprnova.cc:7071 -u YOUR_QUANTUS_WALLET_ADDRESS.rig1 -p x -aa neb -oo stratum+tcp://neb.suprnova.cc:7804 -uu YOUR_NEB_WALLET_ADDRESS.rig1 -pp x --neb-tess-only
```

The card mines Quantus and switches completely to NEB for every NEB TESS block, then back. The SECOND coin takes -aa / -oo / -uu / -pp (two letters). Writing -u twice is the usual mistake. From the NEB hard fork (block 30420, about 9 December 2026) NEB needs the card for every block: the switch turns itself off and NEB keeps the card.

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

## Dual mining with MCA: dividing the card and getting the best speed

MCA can share a card with Quantus, NEB or PRL. Both coins mine at the same time; you decide how much of the
card each one gets with ONE option:

`--dual-split <percent>` is the share of the card aimed at the FIRST coin (`-a`); the second coin (`-aa`) gets
the rest. Allowed: 10 to 90. `--dual-split 80` favours the first coin, `--dual-split 20` the second.

```
./suprminer-neptune -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u YOUR_MCA_WALLET_ADDRESS.rig1 -p x -aa quantus -oo stratum+tcp://quantus.suprnova.cc:7071 -uu YOUR_QUANTUS_WALLET_ADDRESS.rig1 -pp x --dual-split 90
```

Here MCA is the first coin and gets 90 % of the card. The order matters: with `-a quantus ... -aa mca` the same
`--dual-split 90` gives 90 % to Quantus.

**Without the option** the miner uses a default for the pair:

| Pair | Default | Why |
|---|---|---|
| MCA + Quantus | MCA 75 %, Quantus the rest | Quantus needs almost no card memory, MCA needs a lot |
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

- `--dual-split` works for pairs with MCA. For other pairs the miner stops with a message.
- NEB needs about 8 to 10 GB of card memory for its tables. The table was measured on a 32 GB card. On a card with
  16 GB or less give MCA a smaller share (`--dual-split 30` with MCA first) and check that NEB reaches a normal rate.
- `--dual-mca-vram <percent>` is the same setting written from MCA's side (MCA's share whatever the order).
  Use one of the two, not both.
- `--dual-neb-batch <nonces>` limits NEB's batches in a pair. Beside MCA you do not need it: NEB runs with its
  normal batches there, which is faster.
- NEB hard fork (block 30420): the switches that gave NEB the card only for TESS blocks (`--neb-tess-only`,
  `--prl-neb-tess-autoswitch`) have no TESS-only blocks left. With MCA as the second coin the miner then mines
  both coins together and `--dual-split` divides the card. With PRL or Quantus as the second coin NEB keeps the
  card: remove the switch option and use a pair with MCA, or one coin per card.

## Useful options

- `-d 0,1` selects cards (default: all).
- `--power-limit 250,250` sets the board power limit in watts per card (needs administrator / root rights).
- `--api-port 4068` changes the port of the statistics API.
- `./suprminer-neptune --help` lists all options.
