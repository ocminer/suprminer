# Suprminer

A multi-algorithm miner for NVIDIA GPUs, with separate NEB/Quantus/MCA OpenCL packages
for AMD devices, plus a Quantus Vulkan option.

## EXAMPLES · start files for every coin and for dual mining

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

### Dual mining: the rule that trips people up

One miner process, two coins: the FIRST coin uses `-a -o -u -p`, the SECOND coin uses the same letters doubled:
`-aa -oo -uu -pp`. If `-u` appears twice the miner stops with a message about two users: change the second one to `-uu`.
Dual mining needs an NVIDIA card.

### Dual mining: dividing the card and getting the best speed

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

### Useful options

- `-d 0,1` selects cards (default: all).
- `--power-limit 250,250` sets the board power limit in watts per card (needs administrator / root rights).
- `--api-port 4068` changes the port of the statistics API.
- `./suprminer-neptune --help` lists all options.

## New in v1.10.2 · MCA up to 24 % and Quantus up to 5 % faster on Radeon VII / Instinct MI50, PRL FP8 faster on RTX 40 / RTX 50

<!-- discord: amd -->
MCA and Quantus are faster on Radeon VII class cards, and PRL FP8 is faster on RTX 50 and RTX 40 cards.

- **MCA on Radeon VII class cards:** clearly faster, measured on the Radeon Pro VII and the Instinct MI50. The miner picks
  the faster path by the class of the card, not by its name, so a Radeon VII gets it as well; a card on which it does not
  verify keeps mining the way it did.

  Release files of v1.10.1 and v1.10.2 on the same card, our pool, Linux, stock, 0 rejected shares, H/s:

| Card | Setting | v1.10.1 | v1.10.2 | Gain |
|---|---|---:|---:|---:|
| Radeon Pro VII | stock, our pool | 3,643 | 4,547 | **+24.8 %** |
| Instinct MI50 | stock, our pool | 3,665 | 4,566 | **+24.6 %** |

- **Quantus on Radeon VII class cards:** faster, measured on the same two cards and chosen the same way.

  Release files of v1.10.1 and v1.10.2 on the same card, our pool, Linux, stock, 0 rejected shares, MH/s:

| Card | Setting | v1.10.1 | v1.10.2 | Gain |
|---|---|---:|---:|---:|
| Radeon Pro VII | stock, our pool | 211.69 | 221.90 | **+4.8 %** |
| Instinct MI50 | stock, our pool | 205.53 | 215.88 | **+5.0 %** |

- **PRL FP8 on RTX 50 and RTX 40 cards:** faster; the gain differs from card to card.

  Release files of v1.10.1 and v1.10.2 on the same card, Linux, stock, miner-reported TH/s:

| Card | Setting | v1.10.1 | v1.10.2 | Gain |
|---|---|---:|---:|---:|
| RTX 5090 | stock, pool run | 376.45 | 386.40 | **+2.6 %** |
| RTX 4070 Ti SUPER | stock, pool run | 2.25 | 2.80 | **+24.4 %** |

Everything else mines at the speed of v1.10.1: on the other AMD cards we measured (RX 7900 XTX, RX 9070 XT, RX 7600 XT) MCA
and Quantus are unchanged, and the other algorithms are unchanged. On its own, the miner never changes clocks or power limits.

Xelis is now also in the Windows NVIDIA package; we have not yet run it there on real hardware.

Not tested by us on real hardware with this version: the Windows packages, Vega 56 / 64 cards, two Radeon VII class cards in
one process, RTX 20 and Volta cards, H100 / H200 and the newest data-centre Blackwell cards.

## v1.10.1 · Quantus up to 4 % faster on RTX 30 / RTX 40 / RTX 50, Xelis with more paid shares, Tenrai faster beside a CPU miner

Quantus is faster on RTX 30, RTX 40 and RTX 50 cards, Xelis brings more of its hashrate home as paid shares, and Tenrai is
faster on rigs that also mine on the CPU.

- **Quantus, every RTX 30, RTX 40 and RTX 50 card:** faster on all cards of these generations, also on models we never had on
  the bench.

  Release files of v1.10.0 and v1.10.1 on the same card, our pool, Linux, stock, 0 rejected shares, MH/s:

| Card | Setting | v1.10.0 | v1.10.1 | Gain |
|---|---|---:|---:|---:|
| RTX 5090 | stock clocks | 1956.0 | 2036.0 | **+4.1 %** |
| RTX 5080 | stock clocks | 1016.2 | 1055.4 | **+3.9 %** |
| RTX 5070 Ti | stock clocks | 852.7 | 884.6 | **+3.7 %** |
| RTX 4070 Ti SUPER | stock clocks | 743.8 | 773.7 | **+4.0 %** |
| RTX 3070 | stock clocks | 354.3 | 366.9 | **+3.6 %** |
| RTX 3060 Ti | stock clocks | 303.5 | 313.2 | **+3.2 %** |

- **Xelis:** much more of the hashrate now arrives at the pool as fresh, paid shares, on every card class. The rare shares a pool
  refused as "low difficulty" are gone.

- **Tenrai beside a CPU miner:** on a rig whose CPU is fully busy, for example with a CPU miner on all threads, Tenrai is
  faster than before.

  Release files of v1.10.0 and v1.10.1 on the same card with a CPU miner on all threads of the rig, our pool, Linux, MH/s:

| Card | Setting | v1.10.0 | v1.10.1 | Gain |
|---|---|---:|---:|---:|
| RTX 3060 Ti | CPU miner on all 8 threads | 2.910 | 2.950 | **+1.4 %** |

Everything else mines at the speed of v1.10.0. On its own, the miner never changes clocks or power limits.

Xelis is a Linux algorithm in this version: the Windows NVIDIA package does not mine Xelis.

Not tested by us on real hardware with this version: the Windows packages, RTX 20 and Volta cards, H100 / H200 and the newest
data-centre Blackwell cards, and Xelis with two cards in one process.

## v1.10.0 · Tenrai (TRAI) up to 17 % faster at a lowered core clock, Neptune (NPT) up to 54 % faster, SuprRigs link

Tenrai (TRAI) and Neptune (NPT) are faster on NVIDIA, and your rigs can now show up in SuprRigs, our management software for mining rigs.

- **Tenrai, every RTX 30, RTX 40 and RTX 50 card:** all cards of these generations now get the fast kernels, also models
  that ran a slower one before, for example the RTX 5070, RTX 5060, RTX 3060 Ti, RTX 3080 and RTX 3090.
- **Tenrai at a lowered core clock:** cards that run with a core clock cap to save power gain most. The miner adapts to the
  card's clocks at the start and again while mining, about a minute after you change a setting.

  Release files of v1.9.120 and v1.10.0 on the same card, our pool, Linux, 0 rejected shares, MH/s:

| Card | Setting | v1.9.120 | v1.10.0 | Gain |
|---|---|---:|---:|---:|
| RTX 5060 Ti | core clock capped at 2,000 MHz | 2.827 | 3.309 | **+17.1 %** |
| RTX 5080 | core clock capped at 2,000 MHz | 5.962 | 6.644 | **+11.4 %** |
| RTX 5070 Ti | core clock capped at 2,200 MHz | 5.496 | 5.798 | **+5.5 %** |
| RTX 3060 Ti | stock clocks | 2.853 | 2.977 | **+4.3 %** |

  At stock clocks the RTX 5090, RTX 5080, RTX 5070 Ti, RTX 5060 Ti and RTX 3070 mine Tenrai at the speed of v1.9.120.

- **Neptune (NPT):** the optimized search now also runs on RTX 40 cards and on A100 class cards. Every card checks it at
  the start and keeps it when it is faster.

  Release files of v1.9.120 and v1.10.0 on the same card, our pool, Linux, 0 rejected shares, MH/s:

| Card | Setting | v1.9.120 | v1.10.0 | Gain |
|---|---|---:|---:|---:|
| A100 80 GB | stock clocks | 127.600 | 196.400 | **+53.9 %** |
| RTX 4070 Ti SUPER | stock clocks | 170.850 | 207.490 | **+21.4 %** |

- **The fast kernel for every card of a generation.** We went through all coins: a card model we never had on the bench now
  gets the kernels of its generation. This reaches PowMachina on RTX 50, MCA and NEB on A100 / H100 class cards and
  CMP 170HX, PRL (old scheme) on RTX 30 / RTX 40 workstation cards, NEB on the smaller RTX 50 cards, and Tenrai, MCA and
  VIDI on AMD chips of the RX 7000 / RX 9000 families and the Instinct line that were not listed by name.
- **AMD:** the cards show their sales name with the chip name behind it in PowMachina and QUBIQOIN.
- **Clean stop under a service manager (Linux):** `systemctl stop` now ends the miner as Ctrl-C does.

### Say hello to SuprRigs

Running more than one rig? **SuprRigs** is our management software for mining rigs: one friendly page that shows you how all
your machines are doing, with hash rate, shares, temperatures and power at a glance. From this version on, Suprminer can talk to it.

It is made to be a polite guest in your home:

- **It stays on your own network.** SuprRigs only announces itself on the local LAN, and the miner only answers there.
  No SuprRigs in your network? Then nothing is sent, and there is nothing for you to do.
- **It is read-only by default.** SuprRigs can look, but not touch. Starting, stopping or tuning a rig works only if you
  allow it on that rig yourself with `--allow-master-control` and confirm it with a pairing code.
- **Your wallet address is never sent.** SuprRigs sees the machine name, the worker name, the pool host and the card readings.

Prefer to keep a rig to itself, or do you share the network with others? Add `--no-discover` and the miner does not look for SuprRigs.

| Option | What it does |
|---|---|
| *(none)* | Looks for SuprRigs on the local network and reports to it, read-only. |
| `--no-discover` | Do not look for SuprRigs. |
| `--suprrigs-host HOST[:PORT]` | Report to the SuprRigs at this address, for example in another network of yours. |
| `--allow-master-control` | Let your paired SuprRigs start and stop mining and apply card settings. The miner prints the pairing code at the first contact. |
| `--idle` | Start without mining and wait to be started from SuprRigs. Needs `--allow-master-control`. |
| `--master-relearn` | Forget the paired SuprRigs, for example after you reinstalled it. |

On its own, the miner never changes clocks or power limits.

Everything else mines at the speed of v1.9.120.

Not tested by us on real hardware with this version: the Windows packages, RTX 20 and Volta cards, CMP 170HX, H100 / H200 and the
newest data-centre Blackwell cards, AMD chips other than RX 7900 XTX, RX 9070 XT, RX 7600 XT and Instinct MI50, and the SuprRigs link on
Windows (there a stop from SuprRigs ends the miner at once, and card settings are not applied).

## v1.9.120 · Total watts of the rig, Tenrai (TRAI) faster on AMD

The status lines now show the power of the whole rig, and Tenrai (TRAI) is a little faster on AMD.

- **Total watts:** with two or more cards, the total line ends with the sum of all cards, for example
  `[Quantus] total 1724.673 MH/s | A:32 R:0 stale:0 | 837 W total (3 cards)`. Pearl (PRL) prints a line for the whole
  rig every 30 seconds; Neptune (NPT) and Neptune Privacy (XNT) do the same when the API is on
  (`--api`; HiveOS and mmpOS switch it on). It is the power of the graphics cards, not of the whole PC.
- **Quantus on AMD (Linux):** every card now shows its temperature and watts. Before, they were missing or read 0,
  also in the API.
- **MCA on AMD (Linux):** the power reading now also works on the Instinct MI50 and other older cards.
- **Tenrai on AMD:** release files of v1.9.119 and v1.9.120 on the same card, our pool, Linux, stock clocks and power limit,
  0 rejected shares, MH/s:

| Card | v1.9.119 | v1.9.120 | Gain |
|---|---:|---:|---:|
| AMD RX 7900 XTX | 6.228 | 6.277 | **+0.8 %** |
| AMD RX 9070 XT | 4.511 | 4.537 | **+0.6 %** |
| AMD RX 7600 XT | 1.908 | 1.923 | **+0.8 %** |
| AMD Instinct MI50 | 3.104 | 3.143 | **+1.2 %** |

Everything else mines at the speed of v1.9.119.

Not tested by us on real hardware with this version: the Windows packages, RTX 20 and RTX 40 cards, Volta cards. On Windows
with AMD cards, Quantus and MCA show no watts yet.

## v1.9.119 · PowMachina (POWM) faster on NVIDIA and AMD

PowMachina (POWM) is faster on NVIDIA and AMD. Release files of v1.9.118 and v1.9.119 on the same card, our pool, Linux,
stock clocks and power limit, 0 rejected shares:

| Card | v1.9.118 | v1.9.119 | Gain |
|---|---:|---:|---:|
| GTX 1080 Ti | 0.402 | 0.444 | **+10.5 %** |
| A100 80GB PCIe | 1.798 | 1.852 | **+3.0 %** |
| RTX 5060 Ti | 0.848 | 0.865 | **+2.1 %** |
| RTX 5080 | 1.935 | 1.966 | **+1.6 %** |
| RTX 5070 Ti | 1.621 | 1.645 | **+1.5 %** |
| RTX 5090 | 3.178 | 3.217 | **+1.2 %** |
| RTX 3070 | 0.771 | 0.773 | **+0.3 %** |
| AMD RX 7900 XTX | 1.171 | 1.213 | **+3.6 %** |
| AMD RX 9070 XT | 0.781 | 0.788 | **+1.0 %** |

- The A100 is ready to mine within seconds of the first start instead of up to a minute and a half.
- Job changes are picked up faster on NVIDIA, and the miner ends cleanly when it is stopped.
- The RTX 5090 was measured while it shared the card with another service, so its rate reads below a dedicated card.
- Start: `suprminer-neptune -a powm -o stratum+tcp://powm.suprnova.cc:7712 -u YOUR_POWM_ADDRESS.rig1 -p x`
  (or put your address into `start-powm.sh` / `start-powm.bat`).

Everything else is unchanged against v1.9.118, including QUBIQOIN (QBQ).

Not tested by us on real hardware with this version: the Windows packages, RTX 20 and RTX 40 cards, Volta cards.

## v1.9.118 · QUBIQOIN (QBQ, KryptoHash) mining on NVIDIA and AMD

New coin: **QUBIQOIN (QBQ)**, algorithm KryptoHash, `-a qbq`, on NVIDIA and AMD cards. Rates of the release files on our pool, Linux,
stock clocks, 0 rejected shares:

| NVIDIA | QBQ | AMD | QBQ |
|---|---:|---|---:|
| RTX 5090 | **217 MH/s** | RX 7900 XTX | **99.1 MH/s** |
| RTX 5080 | **115 MH/s** | Radeon VII class (Instinct MI50) | **75.0 MH/s** |
| RTX 5070 Ti | **106 MH/s** | RX 9070 XT | **37.9 MH/s** |
| RTX 5060 Ti | **52.8 MH/s** | RX 7600 XT | **31.9 MH/s** |
| RTX 3070 | **51.5 MH/s** |  |  |
| GTX 1080 Ti | **32.5 MH/s** |  |  |

- Start: `suprminer-neptune -a qbq -o stratum+tcp://qbq.suprnova.cc:8984 -u YOUR_QBQ_ADDRESS.rig1 -p x`
  (or put your address into `start-qbq.sh` / `start-qbq.bat`). Your address starts with `qbq1`.
- Other ports: 8983 for small cards, 8985 solo, 8986 with TLS (`stratum+ssl://`), 8987 solo with TLS.
- Works on NVIDIA cards from the GTX 10 series on and on AMD Radeon cards, with 4 GB of memory or more. 0 % miner fee.
- The miner checks its work against the CPU at the start and at every epoch, and checks every share before it is sent.
- In the packages for HiveOS, mmpOS, SMOS and in the Docker images as well.

Everything else is unchanged against v1.9.117.

Not tested by us on real hardware with this version: the Windows packages, cards with less than 8 GB, RTX 20 and Volta cards.
QBQ cannot be part of a dual-mining pair yet.

## v1.9.117 · PowMachina (POWM) up to 28 % faster on GTX 10 cards, Tenrai (TRAI) more efficient on RTX 50

PowMachina (POWM) is faster on GTX 10 cards. Release files of both versions on the same card, our pool, Linux, stock clocks and
power limits, 0 rejected shares:

| Card | v1.9.116 | v1.9.117 | |
|---|---:|---:|---:|
| GTX 1080 Ti | 0.32 MH/s | **0.41 MH/s** | +28 % |

Good to know:

- No overclock is needed for these rates and the miner does not change any clock.
- The miner picks the faster way to run POWM for each card at the first start; nothing has to be set. A GTX 10 card that runs at a
  lowered power limit keeps its v1.9.116 rate.
- **Tenrai (TRAI) on RTX 50 cards and the RTX PRO 6000: improved efficiency**, and up to 0.8 % faster on cards that run into
  their power or temperature limit. Rates at stock: RTX 5090 13.6 MH/s, RTX PRO 6000 12.9 MH/s, RTX 5080 7.2 MH/s,
  RTX 5070 Ti 6.6 MH/s, RTX 5060 Ti 3.3 MH/s.
- Start as before: `suprminer-neptune -a powm -o stratum+tcp://powm.suprnova.cc:7712 -u YOUR_POWM_ADDRESS.rig1 -p x`

Everything else is unchanged against v1.9.116.

Not tested by us on real hardware with this version: the Windows packages, Volta cards (CMP 100-210, Titan V), RTX 20 cards,
H100 / H200 and CMP 170HX.

## v1.9.116 · PowMachina (POWM) up to 4 % faster again on RTX 50 and RTX 30 cards, first start in seconds

PowMachina (POWM) is a few percent faster again on RTX 50 and RTX 30 cards, and the first start is much shorter. Release files of both
versions on the same card, our pool, Linux, stock clocks and power limits, 0 rejected shares:

| Card | v1.9.115 | v1.9.116 | |
|---|---:|---:|---:|
| RTX 5090 | 3.57 MH/s | **3.70 MH/s** | +4 % |
| RTX 5080 | 1.90 MH/s | **1.96 MH/s** | +3 % |
| A100 80GB | 1.81 MH/s | **1.81 MH/s** |  |
| RTX 5070 Ti | 1.63 MH/s | **1.69 MH/s** | +3 % |
| RTX 4070 Ti SUPER | 1.21 MH/s | **1.21 MH/s** |  |
| RTX 5060 Ti | 0.83 MH/s | **0.86 MH/s** | +4 % |
| RTX 3070 | 0.75 MH/s | **0.77 MH/s** | +3 % |

Also new in this version:

- **POWM starts mining sooner on RTX 50 cards:** the first start with this version takes about 8 seconds on these cards (it was
  35 to 45 seconds); later starts are ready in about 2 seconds.
- **POWM shows the right card's temperature and power** on rigs where the driver numbers the cards differently from the miner.
- **Windows, AMD cards:** POWM now shows temperature and power, and the start on rigs with many Radeon cards is more robust (one card
  after the other prepares its program; a card that would wait too long starts with the standard path instead of standing still).

Good to know:

- No overclock is needed for these rates and the miner does not change any clock.
- The miner picks the faster of two ways to run POWM for each card at the first start; nothing has to be set. Where the new way is
  not faster (RTX 40 cards, the A100, a card that is shared with other work) the card keeps its v1.9.115 rate.
- AMD cards mine POWM at the v1.9.115 rates (RX 7900 XTX 1.18 MH/s, RX 9070 XT 0.78 MH/s).
- Start as before: `suprminer-neptune -a powm -o stratum+tcp://powm.suprnova.cc:7712 -u YOUR_POWM_ADDRESS.rig1 -p x`

Everything else is unchanged against v1.9.115.

Not tested by us on real hardware with this version: the Windows packages (including the two Windows points above), RTX 20 cards,
H100 / H200, RTX PRO 6000, CMP 170HX, GTX 10 cards and the Radeon cards other than the two named above.

## v1.9.115 · PowMachina (POWM) up to 31 % faster again on NVIDIA, up to 46 % on AMD

PowMachina (POWM) is much faster again, on NVIDIA and on AMD. Release files of both versions on the same card, our pool, Linux, stock
clocks, 0 rejected shares:

| Card | v1.9.114 | v1.9.115 | |
|---|---:|---:|---:|
| RTX 5090 | 2.85 MH/s | **3.59 MH/s** | +26 % |
| RTX PRO 6000 | 2.82 MH/s | **3.48 MH/s** | +23 % |
| RTX 5080 | 1.49 MH/s | **1.86 MH/s** | +25 % |
| A100 80GB | 1.69 MH/s | **1.80 MH/s** | +7 % |
| RTX 5070 Ti | 1.25 MH/s | **1.64 MH/s** | +31 % |
| RTX 4070 Ti SUPER | 1.05 MH/s | **1.22 MH/s** | +16 % |
| RTX 5060 Ti | 0.65 MH/s | **0.83 MH/s** | +28 % |
| RTX 3070 | 0.59 MH/s | **0.74 MH/s** | +25 % |
| RX 7900 XTX | 0.95 MH/s | **1.18 MH/s** | +24 % |
| RX 9070 XT | 0.65 MH/s | **0.79 MH/s** | +22 % |
| RX 7600 XT | 0.28 MH/s | **0.41 MH/s** | +46 % |
| Instinct MI50 | 0.70 MH/s | **0.71 MH/s** | |

Also faster in this version:

- **Mercatura (MCA) on AMD:** RX 7900 XTX 12.7 -> **14.9 kH/s** (+18 %), RX 9070 XT 8.7 -> **12.3 kH/s** (+42 %), RX 7600 XT 4.84 -> **5.14 kH/s** (+6 %).
- **Tenrai (TRAI) on data-centre cards:** A100 80GB 8.9 -> **9.5 MH/s** (+7 %); H100 and H200 about +12 % (14.8 -> 16.6 MH/s on an H100, measured with a development build).
- **Quantus on AMD:** a few percent on the RX 7600 XT (108.5 -> 111.3 MH/s) and the Instinct MI50.
- More Radeon models (RX 5000, RX 6000, RX 7700 / 7800, RX 9060) now take the tuned AMD paths for POWM, MCA, Quantus and Tenrai.

Good to know:

- No overclock is needed for these rates and the miner does not change any clock.
- POWM measures the card at its first start with this version (half a minute to a minute and a half, depending on the card); later
  starts are ready at once, now on AMD too.
- Fixed: POWM on NVIDIA could stay at a lower speed on later starts after one start under unusual conditions.
- Start as before: `suprminer-neptune -a powm -o stratum+tcp://powm.suprnova.cc:7712 -u YOUR_POWM_ADDRESS.rig1 -p x`

Everything else is unchanged against v1.9.114.

Not tested by us on real hardware with this version: the Windows packages, RTX 20 cards, H100 / H200, CMP 170HX, and the Radeon
models named in the last point above. The RTX PRO 6000 row was measured with a build of the same code before the release files existed.

## v1.9.114 · PowMachina (POWM) up to 64 % faster on NVIDIA

PowMachina (POWM) is much faster on NVIDIA cards. Release files of both versions on the same card, our pool, Linux, stock
clocks, 0 rejected shares:

| Card | v1.9.113 | v1.9.114 | |
|---|---:|---:|---:|
| RTX 5090 | 1.78 MH/s | **2.85 MH/s** | +60 % |
| RTX 5080 | 0.93 MH/s | **1.49 MH/s** | +60 % |
| RTX 5070 Ti | 0.84 MH/s | **1.25 MH/s** | +49 % |
| RTX 4070 Ti SUPER | 0.64 MH/s | **1.05 MH/s** | +64 % |
| RTX 5060 Ti | 0.42 MH/s | **0.65 MH/s** | +55 % |
| RTX 3070 | 0.40 MH/s | **0.59 MH/s** | +47 % |

- No overclock is needed for these rates and the miner does not change any clock.
- Expect the card at its power limit with POWM. `--power-limit` caps the power if you want the card cooler; the miner
  then measures itself again at the next start.
- The first start with this version measures the card for about half a minute, later starts are ready at once.
- Start as before: `suprminer-neptune -a powm -o stratum+tcp://powm.suprnova.cc:7712 -u YOUR_POWM_ADDRESS.rig1 -p x`

Everything else is unchanged against v1.9.113: POWM on AMD and all other algorithms.

Not tested by us on real hardware with this version: the Windows packages, RTX 20 cards, data-centre cards (A100, H100,
RTX PRO 6000). GTX 10 and Volta cards keep their previous POWM speed.

## v1.9.113 · PowMachina (POWM) faster on AMD

PowMachina (POWM) is faster on AMD cards. Release files of both versions on the same card, our pool, Linux, stock clocks,
0 rejected shares:

| Card | v1.9.112 | v1.9.113 | |
|---|---:|---:|---:|
| RX 7900 XTX | 0.901 MH/s | **0.954 MH/s** | +5.9 % |
| RX 9070 XT | 0.643 MH/s | **0.646 MH/s** | +0.5 % |

- RX 7600 XT and Instinct MI50 / Radeon VII, measured during development with the same code: 0.259 -> 0.279 MH/s (+7.5 %)
  and 0.49 -> up to 0.70 MH/s (+18 % to +43 %, depending on how well the card is cooled).
- Start as before: `suprminer-neptune -a powm -o stratum+tcp://powm.suprnova.cc:7712 -u YOUR_POWM_ADDRESS.rig1 -p x`

Everything else is unchanged against v1.9.112: POWM on NVIDIA and all other algorithms.

Not tested by us on real hardware: the Windows packages, Volta cards, RTX 20 cards.

## v1.9.112 · Tenrai (TRAI) on Volta cards (CMP 100-210, Tesla V100)

Tenrai (TRAI) now starts on NVIDIA Volta cards: CMP 100-210, Tesla V100, TITAN V. With v1.9.111 these cards stopped at the
start with `initialization failed (CUDA 209)`.

- We have no Volta card in our own rigs, so this release was not run on one by us. If your CMP 100-210 or V100 still does not
  start, or you want to share its hashrate, tell us in our Discord.
- Start as before: `suprminer-neptune -a tenrai -o stratum2+tls://trai.suprnova.cc:8686 -u YOUR_TRAI_ADDRESS.rig1 -p x`

Everything else is unchanged against v1.9.111, including the PowMachina (POWM) speeds of that version.

Not tested by us on real hardware: Volta cards, the Windows packages, RTX 20 cards.

## v1.9.111 · PowMachina (POWM) faster on NVIDIA and AMD

PowMachina (POWM) is faster on NVIDIA and AMD. Our pool, Linux, stock clocks, v1.9.110 -> v1.9.111:

| Card | v1.9.110 | v1.9.111 | |
|---|---:|---:|---:|
| Instinct MI50 / Radeon VII | 0.31 MH/s | **0.49 MH/s** | +58 % |
| RX 7900 XTX | 0.80 MH/s | **0.90 MH/s** | +12 % |
| A100 80GB | 1.60 MH/s | **1.69 MH/s** | +5 % |
| RTX PRO 6000 | 1.67 MH/s | **1.72 MH/s** | +3 % |
| RX 7600 XT | 0.254 MH/s | **0.262 MH/s** | +3 % |
| RTX 5080 | 0.925 MH/s | **0.937 MH/s** | +1.3 % |
| RTX 5070 Ti | 0.844 MH/s | **0.853 MH/s** | +1.1 % |
| RTX 5060 Ti | 0.419 MH/s | **0.424 MH/s** | +1.2 % |
| RTX 5090 | 1.78 MH/s | **1.80 MH/s** | +1 % |

- The gain on RTX cards depends on the system; the figures are from our rigs. RX 9070 XT is unchanged (0.64 MH/s).
- The first start of a card takes about a minute longer: the miner measures the card once and keeps the result, so every
  later start is ready within seconds. After changing clocks, slot or driver, start once with the environment variable
  `POWM_RETUNE=1`.
- Start as before: `suprminer-neptune -a powm -o stratum+tcp://powm.suprnova.cc:7712 -u YOUR_POWM_ADDRESS.rig1 -p x`

All other algorithms are unchanged.

Not tested by us on real hardware: the Windows packages, RTX 20 and GTX 10 cards. POWM cannot be part of a dual-mining pair yet.

## v1.9.110 · PowMachina (POWM) GPU mining on NVIDIA and AMD

New coin: **PowMachina (POWM)**, GPU lane, `-a powm`. Our pool, Linux, stock clocks:

| NVIDIA | POWM | AMD | POWM |
|---|---:|---|---:|
| RTX 5090 | **1.78 MH/s** | RX 7900 XTX | **0.80 MH/s** |
| A100 80GB | **1.60 MH/s** | RX 9070 XT | **0.64 MH/s** |
| RTX 5080 | **0.93 MH/s** | RX 7600 XT | **0.24 MH/s** |
| RTX 5070 Ti | **0.84 MH/s** | | |
| RTX 4070 Ti SUPER | **0.64 MH/s** | | |
| RTX 5060 Ti | **0.42 MH/s** | | |
| RTX 3070 | **0.40 MH/s** | | |

- Start: `suprminer-neptune -a powm -o stratum+tcp://powm.suprnova.cc:7712 -u YOUR_POWM_ADDRESS.rig1 -p x`
  (or put your address into `start-powm.sh` / `start-powm.bat`).
- This mines PowMachina's GPU lane. The coin's CPU lane is mined with our
  [cpuminer-opt-supr](https://github.com/ocminer/cpuminer-opt-supr/releases/latest) (`-a rx/powm`), which can run beside it.

All other algorithms are unchanged.

## v1.9.109 · Tenrai (TRAI) faster on RTX 50 and RTX 30, full speed again after a slow spell

Same card, v1.9.108 and v1.9.109, our pool, Linux, stock clocks:

| GPU | Tenrai v1.9.108 | Tenrai v1.9.109 | Gain |
|---|---:|---:|---:|
| RTX 5080 (x1 riser) | 7.05 MH/s | **7.15 MH/s** | **+1.4 %** |
| RTX 5080 | 7.21 MH/s | **7.26 MH/s** | **+0.7 %** |
| RTX 5070 Ti | 6.58 MH/s | **6.63 MH/s** | **+0.7 %** |
| RTX 5060 Ti | 3.31 MH/s | **3.33 MH/s** | **+0.6 %** |
| RTX 3070 (x1 riser) | 3.19 MH/s | **3.20 MH/s** | **+0.3 %** |

- Tenrai is faster on RTX 50 and RTX 30 cards, most on cards that sit on x1 risers. The RTX 5090 keeps its speed.
- Tenrai returns to full speed by itself after a card was slowed for a while (power limit, clock cap, heat).
  Before, the miner could stay up to 10 % slower until it was restarted.
- RTX 20 cards get their own Tenrai kernel image, and 6 GB RTX 20 cards keep enough card memory free.

All other algorithms are unchanged.

## v1.9.108 · Tenrai (TRAI) +6 % on the A100, clear message when the NVIDIA driver is too old

Same card, v1.9.107 and v1.9.108, our pool, Linux, stock clocks:

| GPU | Tenrai v1.9.107 | Tenrai v1.9.108 | Gain |
|---|---:|---:|---:|
| A100 80GB PCIe | 8.6 MH/s | **9.1 MH/s** | **+6 %** |

- Tenrai is faster on the A100; the A30 takes the same path.
- When the NVIDIA driver is too old, the miner now says so and names the installed driver and the one it needs.
  Before, it reported that no GPU was found.
- The NVIDIA packages need NVIDIA driver 580 or newer (610 or newer recommended), on Windows and Linux.

All other algorithms are unchanged.

## v1.9.107 · Tenrai (TRAI) faster on the RTX 5090, one pool connection per GPU

Same card, v1.9.106 and v1.9.107, our pool, Linux, stock clocks:

| GPU | Tenrai v1.9.106 | Tenrai v1.9.107 | Gain |
|---|---:|---:|---:|
| RTX 5090 | 12.6 MH/s | **13.0 MH/s** | **+3 %** |

- Steadier speed on the RTX 5090 when the pool sends new jobs often.
- Small speed-ups on AMD: RX 7900 XTX, RX 7600 XT, RX 9070 XT and Instinct MI50.
- Tenrai now uses one pool connection per GPU by default and keeps up to six jobs ready per connection
  (`--tenrai-standby N`). `--tenrai-conns N` (1 to 8) still opens more connections.

All other algorithms are unchanged.

## v1.9.106 · MCA up to +17 % on AMD, Quantus +19 % on Instinct MI50, Tenrai on Pascal cards

Same card, v1.9.105 and v1.9.106, our pools, Linux, stock clocks:

**MCA (`-a mca`)**

| GPU | v1.9.105 | v1.9.106 | Gain |
|---|---:|---:|---:|
| RX 9070 XT | 7,320 H/s | **8,533 H/s** | **+17 %** |
| RX 7900 XTX | 12,001 H/s | **13,035 H/s** | **+9 %** |
| RTX 5080 | 20,267 H/s | **20,639 H/s** | **+1.8 %** |
| RTX 5060 Ti | 9,553 H/s | **9,718 H/s** | **+1.7 %** |
| Instinct MI50 | 3,596 H/s | **3,655 H/s** | **+1.6 %** |

- The first MCA share arrives much sooner after the start (RTX 5080: about 16 s → 9 s).

**Quantus (`-a quantus`)**

| GPU | v1.9.105 | v1.9.106 | Gain |
|---|---:|---:|---:|
| Instinct MI50 | 146 MH/s | **174 MH/s** | **+19 %** |
| RTX 5080 | 974 MH/s | **997 MH/s** | **+2.3 %** |
| RX 9070 XT | 255 MH/s | **258 MH/s** | **+1.3 %** |

**Tenrai (`-a tenrai`)**

| GPU | v1.9.105 | v1.9.106 | Gain |
|---|---:|---:|---:|
| RX 7600 XT | 1.85 MH/s | **1.90 MH/s** | **+2.7 %** |
| RX 7900 XTX | 6.09 MH/s | **6.21 MH/s** | **+1.9 %** |
| RX 9070 XT | 4.40 MH/s | **4.49 MH/s** | **+1.9 %** |

- New: Pascal cards (GTX 10 series, sm_60 / sm_61) mine Tenrai.
- CMP 170HX: own Tenrai path, about 6.6 MH/s on our card.
- RTX 40 cards with 66 SMs start Tenrai sooner.

**NOID:** shorter start on the RTX 5080.

VIDI, NEB, PRL and PRL FP8 are unchanged.

Not tested on real hardware: the Windows packages.

## v1.9.105 · Tenrai answers new jobs faster on NVIDIA, mmpOS takes every coin name

**Tenrai (`-a tenrai`) on NVIDIA cards:** after every new job from the pool, the miner switches over sooner, so fewer results arrive late. Same card, v1.9.104 and v1.9.105, recorded pool jobs, Linux:

| GPU | Results of a new job reach the pool | Latest result of an old job after the switch |
|---|---:|---:|
| RTX 5060 Ti | **174 ms earlier** | 344 ms → **5 ms** |
| RTX 5080 | **143 ms earlier** | 208 ms → **2 ms** |
| RTX 3070 | **82 ms earlier** | 174 ms → **4 ms** |

- The first result after the start arrives about 0.35 s sooner on the RTX 5080.
- Steady speed stays as in v1.9.104 (RTX 5090 13.5, RTX 5080 7.2, RTX 5060 Ti 3.3 MH/s).

**mmpOS:** the package accepts every coin name in the mmpOS settings (TRAI, VIDI, NEB, QUANTUS, NOID, PRL, MCA and more) and uses TLS by itself when a Suprnova TLS port is set (for example `trai.suprnova.cc:8686`).

AMD cards, VIDI, NEB, NOID, Quantus, PRL, PRL FP8 and MCA are unchanged.

Not tested on real hardware: the Windows packages.

## v1.9.104 · VIDI +13 % on the RTX 5090, Tenrai faster on AMD and NVIDIA, mmpOS stats fixed

**VIDI (`-a vidi`)**, same card, v1.9.103 and v1.9.104, our pool, Linux, stock clocks:

| GPU | v1.9.103 | v1.9.104 | Gain |
|---|---:|---:|---:|
| RTX 5090 | 9.1 units/s | **10.3 units/s** | **+13 %** |

- Much quicker start on PCs with older processors (on our 4-core test PC: 42 s → 12 s to the first work).

**Tenrai (`-a tenrai`)**, same card, v1.9.103 and v1.9.104, our pool, Linux, stock clocks:

| GPU | v1.9.103 | v1.9.104 | Gain |
|---|---:|---:|---:|
| Instinct MI50 | 2.56 MH/s | **2.82 MH/s** | **+10 %** |
| RX 7600 XT | 1.77 MH/s | **1.85 MH/s** | **+4 %** |
| RX 7900 XTX | 5.84 MH/s | **6.08 MH/s** | **+4 %** |
| RX 9070 XT | 4.33 MH/s | **4.40 MH/s** | **+2 %** |
| RTX 3070 | 3.14 MH/s | **3.21 MH/s** | **+2 %** |
| RTX 5060 Ti | 3.25 MH/s | **3.32 MH/s** | **+2 %** |
| RTX 5090 | 13.42 MH/s | **13.52 MH/s** | **+0.7 %** |

- NVIDIA cards reach full speed sooner after the start.
- Windows: fix for Tenrai on Radeon VII and Instinct MI50.

**mmpOS:** the dashboard shows speed and shares for every card again, on NVIDIA and AMD; the package starts with mmpOS's own settings.

NEB, NOID, Quantus, PRL, PRL FP8 and MCA are unchanged.

Not tested on real hardware: the Windows packages.

## v1.9.103 · VIDI 2.6x faster on RTX 50, NEB faster on AMD

**VIDI (`-a vidi`) is much faster on RTX 50 cards.** Same card, v1.9.102 and v1.9.103, our pool, Linux, stock clocks:

| GPU | v1.9.102 | v1.9.103 | Gain |
|---|---:|---:|---:|
| RTX 5090 | 3.45 units/s | **8.9 units/s** | **2.6x** |

- If VIDI misbehaves on your card, `VIDI_BATCH=0` goes back to the previous way.

**NEB (`-a neb`)**
- AMD, same card and recorded network jobs, v1.9.102 and v1.9.103: Instinct MI50 **+22 %**, RX 7900 XTX **+9 %**, RX 9070 XT **+8 %**, RX 7600 XT **+2 %**.
- RTX 5080 and RTX 5090: much shorter start-up and faster switch to a new network model.

**mmpOS:** the package starts the installed miner correctly and carries the name of the AMD package that mmpOS expects.

Tenrai, NOID, Quantus, PRL, PRL FP8 and MCA are unchanged.

Not tested on real hardware: the new VIDI way on RTX 30 / 40 cards and on cards with 10 to 16 GB, and the Windows packages.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.103)

## v1.9.102 · Tenrai (TRAI) on AMD cards, up to 7 % faster on NVIDIA

**New: Tenrai (`-a tenrai`) on AMD cards.** Measured on Linux, stock clocks:

| GPU | Tenrai |
|---|---:|
| RX 7900 XTX | **5.9 MH/s** |
| RX 9070 XT | **4.3 MH/s** |
| Instinct MI50 | **2.4 MH/s** |
| RX 7600 XT | **1.8 MH/s** |

**Faster again on NVIDIA.** Same card, v1.9.101 and v1.9.102, Linux, stock clocks:

| GPU | v1.9.101 | v1.9.102 | Gain |
|---|---:|---:|---:|
| RTX 5090 | 12.8 MH/s | **13.5 MH/s** | **+6 %** |
| RTX PRO 6000 | 11.9 MH/s | **12.7 MH/s** | **+7 %** |
| RTX 5080 | 6.9 MH/s | **7.2 MH/s** | **+5 %** |
| RTX 5060 Ti | 3.19 MH/s | **3.27 MH/s** | **+3 %** |
| RTX 3070 | 2.98 MH/s | **3.16 MH/s** | **+6 %** |

New in the table: RTX 4070 Ti SUPER **4.9 MH/s**.

```
./suprminer-neptune -a tenrai -o stratum+tls://trai.suprnova.cc:8686 -u YOUR_TRAI_ADDRESS.rig1 -p x
```

- Nothing to set: the miner measures each card at the start and uses the fastest setting for it.
- **"dataset item 0 differs from the CPU derivation":** if a card calculates its mining data wrongly, the miner now switches to a second
  way of calculating it, and only then to the CPU. With several cards the CPU does this work once for all of them. If a card is still
  refused, please send us the log.
- Start files for Tenrai are in the packages: `start-tenrai.bat` (Windows) and `start-tenrai.sh` (Linux).
- Tenrai shows power and temperature of the right card in rigs with several cards.
- VIDI: after a new block the miner drops the old work at once.

The GPU code of NEB, NOID, Quantus, PRL, PRL FP8, MCA and VIDI is unchanged.

Not tested on real hardware: RTX 20 cards, RX 6000 cards and the Windows packages.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.102)

## v1.9.101 · Tenrai (TRAI) up to 12 % faster

**Tenrai (`-a tenrai`) is faster on every card we measured.** Same card, v1.9.100 and v1.9.101, Linux, stock clocks:

| GPU | v1.9.100 | v1.9.101 | Gain |
|---|---:|---:|---:|
| RTX PRO 6000 | 10.71 MH/s | **12.0 MH/s** | **+12 %** |
| RTX 5090 | 11.84 MH/s | **12.8 MH/s** | **+8 %** |
| RTX 5080 | 6.30 MH/s | **6.9 MH/s** | **+9 %** |
| RTX 3070 | 2.81 MH/s | **2.99 MH/s** | **+6 %** |

```
./suprminer-neptune -a tenrai -o stratum+tls://trai.suprnova.cc:8686 -u YOUR_TRAI_ADDRESS.rig1 -p x
```

- Nothing to set: the miner measures each card at the start and uses the fastest setting for it.
- A card in a fast PCIe slot gains the most. The miner uses up to 128 MB of system memory per card for this.
- **Fixed: "dataset item 0 differs from the CPU derivation".** A card that calculates its mining data wrongly at the start now does it
  again; if that does not help, the CPU calculates the data, which can take a few minutes. Every card of a rig is checked now. If a
  card is still refused, please send us the log: it names the card and the driver.
- The start screen shows the right version again.
- The AMD packages now say clearly that Tenrai needs the NVIDIA package.

All other algorithms (VIDI, NEB, NOID, Quantus, PRL, PRL FP8, MCA) are unchanged against v1.9.100.

Not tested on real hardware: RTX 20 and RTX 40 cards, and the Windows packages.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.101)

## v1.9.100 · Tenrai MAINNET: required update for `-a tenrai`

**The Tenrai mainnet is live, and only v1.9.100 mines it.** Every earlier Suprminer version was made for the pre-launch chain
and stops with `the server serves another chain than Tenrai mainnet`. Please update if you mine Tenrai (TRAI).

```
./suprminer-neptune -a tenrai -o stratum+tls://trai.suprnova.cc:8686 -u YOUR_TRAI_ADDRESS.rig1 -p x
```

Running on our own rigs on the mainnet since 06:55 UTC: RTX 5090 11.5 MH/s, RTX 5080 6.3, RTX 5070 Ti 5.7, RTX 5060 Ti 2.9,
RTX 3070 2.8, 0 rejected shares.

- Balances of the pre-launch chain do not carry over. Use an address of a wallet whose recovery words you have.
- Tenrai needs an NVIDIA card with about 4 GB of free memory. On rigs with little system memory add `--tenrai-light-verify`.
- **The start screen of this build still shows v1.9.99.** To get you mining quickly, the files are the v1.9.99 programs with the
  mainnet setting corrected.

All other algorithms are unchanged against v1.9.99: if you do not mine Tenrai, there is no need to update.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.100)

## v1.9.99 · Windows: AMD Radeon VII class cards mine NEB again

- Windows with AMD cards: with Microsoft's "OpenCL and OpenGL Compatibility Pack" installed, every AMD card was listed
  twice and NEB stopped with `Total Thread Group Shared Memory storage is 43204, exceeded 32768. Validation failed.`
  That second entry is skipped now (as for MCA, Quantus and SHA3T since v1.9.90).
- Radeon VII / Instinct MI50 class cards on Windows: NEB no longer prepares work that does not fit the smaller local
  memory the Windows driver gives these cards.

All other algorithms and Linux are unchanged against v1.9.98.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.99)

## v1.9.98 · VIDI mining on NVIDIA and AMD cards: `-a vidi`

**New algorithm: VIDI (`-a vidi`)** for NVIDIA and AMD cards, in the Linux, Windows, HiveOS, mmpOS, SMOS and Docker
packages.

```
./suprminer-neptune -a vidi -o stratum+tcp://vidi.suprnova.cc:8422 -u YOUR_VIDI_ADDRESS.rig1 -p x
```

**The VIDI mainnet starts on 17 December 2026 at 12:00 UTC**, and our pool opens with it. Before that time nothing is paid;
install the miner and let it download the model ahead of the start.

Measured with the release binary on our pool on the VIDI test network, before the mainnet start, Linux, full board power. One
unit is one complete VIDI work unit:

| GPU | VIDI |
|---|---:|
| RTX 5090 | **3.4 units/s** |
| RTX 5070 Ti | **1.9 units/s** |
| RX 7900 XTX | **0.8 units/s** |
| RX 9070 XT | **0.7 units/s** |
| RX 7600 XT | **0.28 units/s** |
| Instinct MI50 | **0.2 units/s** |

- Pool: `stratum+tcp://vidi.suprnova.cc:8422`, encrypted `stratum+tls://vidi.suprnova.cc:8424`; SOLO
  `stratum+tcp://vidi.suprnova.cc:8423`, encrypted `stratum+tls://vidi.suprnova.cc:8425`.
- Cards: NVIDIA RTX 30 or newer, AMD RX 6000 or newer, each with **at least 10 GB of memory**. A smaller card in the rig is
  named and left out, the others mine. Tested are the cards in the table and the RTX 5080.
- The first start downloads the network's model once (8.7 GB, 8.2 GB on disk), checks every file and keeps it in the folder
  `vidi-model` next to the miner. `--vidi-model DIR` puts it elsewhere, several rigs can share one folder on the network.
- Docker and mining systems: point `--vidi-model` to a folder that survives an update (with Docker a mounted volume), otherwise
  the model is downloaded again.
- Before a card mines it computes the network's published test input and must get the published result bit for bit.
- All cards of a rig mine in one process; `-d 0,2` selects cards.

All other algorithms (NEB, Tenrai, NOID, Quantus, PRL, PRL FP8, MCA) are unchanged against v1.9.97.

The Windows packages contain the same VIDI code; they were built and passed the automatic tests, but were not run on
Windows hardware.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.98)

## v1.9.97 · NEB on AMD cards: full speed on the network's current models

**Required update for NEB (`-a neb`) on AMD cards.** The models the NEB network trains since 15 December need
v1.9.97 on AMD cards: earlier versions do not reach these speeds on them. Measured with the release binary on our pool
on 15 December, Linux, full board power:

| GPU | NEB with v1.9.97 |
|---|---:|
| RX 7900 XTX | **603 MH/s** |
| RX 9070 XT | **458 MH/s** |
| RX 7600 XT | **183 MH/s** |
| Instinct MI50 | **162 MH/s** |

Every share is checked on the CPU before it is sent. Nothing changes in your command line:

```
./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u YOUR_NEB_ADDRESS.rig1 -p x
```

NVIDIA cards and all other algorithms (Tenrai, NOID, Quantus, PRL, PRL FP8, MCA) are unchanged against v1.9.96.

The Windows AMD package contains the same change; the figures were measured on Linux.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.97)

## v1.9.96 · Tenrai (TRAI) mining on NVIDIA cards: `-a tenrai`

**New algorithm: Tenrai / TenQ (`-a tenrai`, also `-a trai` or `-a tenq`)** for NVIDIA cards, in the Linux, HiveOS,
mmpOS, SMOS, Docker and Windows NVIDIA packages.

```
./suprminer-neptune -a tenrai -o stratum+tls://trai.suprnova.cc:8686 -u YOUR_TRAI_ADDRESS.rig1 -p x
```

- Pool: `stratum+tls://trai.suprnova.cc:8686` or `stratum2+tls://trai.suprnova.cc:8686` (encrypted),
  `stratum+tcp://trai.suprnova.cc:8684` (plain).
- All NVIDIA cards of a rig mine in one process, each with its own nonce range; `-d 0,2` selects cards.
- Every find is checked on the CPU before it is sent.
- Memory: about 4 GB free on the card (on 8 GB cards nothing else may run on it) and about 2 GB of system memory per
  card; on rigs with little system memory add `--tenrai-light-verify`.

Tested with the release binaries on RTX 5090, RTX 5080, RTX 5070 Ti, RTX 5060 Ti, RTX 4070 Ti SUPER and RTX 3070 on
our pool: about 220,000 shares accepted, no hardware error, three cards in one process included. Speed figures follow
once the network has started: before the start, the pool's difficulty limits every card.

Known limit: if the pool rejects shares of one card ("Above the share target") while the miner shows `HW:0` for it,
that card's memory is likely unstable; lower its memory overclock.

NOID, NEB, Quantus, PRL, PRL FP8, MCA and all AMD packages are unchanged against v1.9.95.

The Windows package contains the same Tenrai code; it was built and passed the automatic tests, but was not run on
Windows hardware.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.96)

## v1.9.95 · NOID faster on RTX 30, RTX 40 and RTX 50: RTX 5090 +3.8 %, RTX 4070 Ti SUPER +2.8 %

**NOID (`-a noid`) is faster on RTX 30, RTX 40 and RTX 50 cards.** Measured with the release binaries of both versions
on the same card, on our pool, Linux, full board power:

| GPU | v1.9.94 | v1.9.95 | Gain |
|---|---:|---:|---:|
| RTX 5090 (600 W) | 276.7 MH/s | **287.2 MH/s** | +3.8 % |
| RTX 5080 (400 W) | 145.8 MH/s | **147.6 MH/s** | +1.2 % |
| RTX 5070 Ti (300 W) | 118.2 MH/s | **119.5 MH/s** | +1.1 % |
| RTX 5060 Ti (180 W) | 54.6 MH/s | **56.0 MH/s** | +2.7 % |
| RTX 4070 Ti SUPER (285 W) | 108.4 MH/s | **111.4 MH/s** | +2.8 % |
| RTX 3070 (240 W) | 49.4 MH/s | **50.5 MH/s** | +2.2 % |

The RTX 5080 and the RTX 5070 Ti also draw about 20 W less at the new speed (379 instead of 400 W, 268 instead of
287 W). Every share is checked on the CPU before it is sent; on the pool the gates ran on all these cards without a
rejected NOID share, two cards in one process and dual mining with NEB included. Nothing changes in your command line:

```
./suprminer-neptune -a noid -o stratum+tcp://noid.suprnova.cc:3337 -u YOUR_NOID_ADDRESS.rig1 -p x
```

GTX 16 / RTX 20 cards and the CMP 170HX run NOID as in v1.9.94. NEB, Quantus, PRL, PRL FP8, MCA and all AMD packages
are unchanged against v1.9.94.

The Windows packages contain the same NOID kernels; the figures were measured on Linux.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.95)

## v1.9.94 · NEB faster on RTX 30: RTX 3070 +7 to +10 %; RTX 50 a little faster

**NEB (`-a neb`) is faster, most of all on RTX 30 cards.** On NEB your hashrate follows the model of the block: a new
model starts heavy and gets lighter block by block. Measured with the release binaries of both versions on the same card
and the same recorded mainnet blocks of 15 December (a light, a typical and a heavy model), Linux, full board power:

| GPU | Model | v1.9.93 | v1.9.94 | Gain |
|---|---|---:|---:|---:|
| RTX 3070 | light | 548 MH/s | **606 MH/s** | +10.5 % |
| RTX 3070 | typical | 446 MH/s | **486 MH/s** | +9.1 % |
| RTX 3070 | heavy | 189 MH/s | **201 MH/s** | +6.7 % |
| RTX 5060 Ti | typical | 501 MH/s | **508 MH/s** | +1.3 % |
| RTX 5070 Ti | typical | 1.091 GH/s | **1.097 GH/s** | +0.6 % |
| RTX 5080 | typical | 1.348 GH/s | **1.357 GH/s** | +0.6 % |
| RTX 5090 | typical | 2.645 GH/s | **2.664 GH/s** | +0.7 % |

On the light and the heavy model the RTX 50 cards gain +0.3 to +0.8 % as well; on the light model the RTX 5090 reaches
3.31 GH/s, the RTX 5080 1.69 GH/s, the RTX 5070 Ti 1.36 GH/s and the RTX 5060 Ti 0.63 GH/s. The RTX 4070 Ti SUPER runs
at the level of v1.9.93 (0.90 GH/s on the typical model). Every share is checked on the CPU before it is sent; on the
pool the gates ran on all these cards without a rejected share, three cards in one process included. Nothing changes in
your command line:

```
./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u YOUR_NEB_WALLET_ADDRESS.rig1 -p x
```

Quantus, PRL, PRL FP8, MCA, NOID, dual mining and all AMD packages are unchanged against v1.9.93.

The Windows packages contain the same NEB kernels; the figures were measured on Linux.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.94)

## v1.9.93 · Quantus faster on RTX 30 and RTX 40: RTX 3070 +3.0 %, RTX 4070 Ti SUPER +3.1 %

**Quantus (`-a quantus`) is faster on RTX 30 and RTX 40 cards.** Measured with the release binaries of both versions on
the same card, on our pool, Linux, full board power:

| GPU | v1.9.92 | v1.9.93 | Gain |
|---|---:|---:|---:|
| RTX 3070 (250 W) | 347.8 MH/s | **358.3 MH/s** | +3.0 % |
| RTX 4070 Ti SUPER (285 W) | 721.8 MH/s | **744.4 MH/s** | +3.1 % |
| RTX 5070 Ti (300 W) | 842.9 MH/s | **846.9 MH/s** | +0.5 % |

Every share is checked on the CPU before it is sent; the gates on the pool ran without a rejected share. Nothing
changes in your command line:

```
./suprminer-neptune -a quantus -o stratum+tcp://quantus.suprnova.cc:7071 -u YOUR_QUANTUS_WALLET_ADDRESS.rig1 -p x
```

The other RTX 50 cards run Quantus at the level of v1.9.92. NEB, PRL, PRL FP8, MCA, NOID, dual mining and all AMD
packages are unchanged against v1.9.92.

The Windows packages contain the same Quantus kernels; the figures were measured on Linux.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.93)

## v1.9.92 · NEB up to 16 % faster on heavy models (RTX 50), PRL a little faster on RTX 30 / RTX 40

**NEB (`-a neb`) is faster on the heavy models.** On NEB your hashrate follows the model of the block: a new model
starts heavy and gets lighter block by block. v1.9.92 is faster where it used to be slowest. Measured with the release
binaries of both versions on the same card and the same recorded mainnet blocks, Linux, full board power:

| GPU | Model | v1.9.91 | v1.9.92 | Gain |
|---|---|---:|---:|---:|
| RTX 5090 | heaviest | 350 MH/s | **405 MH/s** | +16 % |
| RTX 5080 | heaviest | 217 MH/s | **247 MH/s** | +14 % |
| RTX 5070 Ti | heaviest | 181 MH/s | **208 MH/s** | +15 % |
| RTX 5090 | heavy | 446 MH/s | **454 MH/s** | +2 % |
| RTX 5080 | heavy | 277 MH/s | **279 MH/s** | +1 % |

On middle and light models v1.9.92 runs at the level of v1.9.91 or slightly above it; on a light model the RTX 5090
reaches 1.61 GH/s, the RTX 5080 0.86 GH/s and the RTX 5070 Ti 0.72 GH/s. Every
share is checked on the CPU before it is sent; the gates on the pool ran without a rejected share. Nothing changes in
your command line:

```
./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u YOUR_NEB_WALLET_ADDRESS.rig1 -p x
```

**PRL, today's scheme (`-a prlold`), is a little faster on RTX 30 and RTX 40 cards on Linux:** RTX 3070 83.0 → 83.7 TH/s, RTX 4070 Ti SUPER
178.3 → 180.3 TH/s, release binaries of both versions on the same card, on the pool.

**Quantus on AMD:** more Radeon models now take the faster code that v1.9.91 brought to the RX 7900, RX 9070 and
RX 7600 classes and to the Radeon VII. A card or a driver that cannot run it continues in compatibility mode by itself.

Quantus on NVIDIA, MCA, PRL FP8, NOID and dual mining are unchanged against v1.9.91.

The Windows packages contain the same NEB kernels; the figures were measured on Linux, and the PRL change is in the
Linux packages.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.92)

## v1.9.91 · Quantus far faster on AMD: RX 7900 XTX +28 %, RX 9070 XT +27 %, and it starts again on the current AMD driver

**Quantus (`-a quantus`) is far faster on AMD cards.** Measured with the release binaries of both versions on the same
card, on the pool, Linux, stock settings:

| GPU | v1.9.90 | v1.9.91 | Gain |
|---|---:|---:|---:|
| RX 7900 XTX | 263 MH/s | **336 MH/s** | +28 % |
| RX 9070 XT | 201 MH/s | **256 MH/s** | +27 % |
| RX 7600 XT | did not start ¹ | **107 MH/s** | |
| Radeon VII / Instinct MI50 | did not start ¹ | **160 MH/s** | |

¹ **Fix for the current AMD Linux driver.** With the AMD OpenCL driver of ROCm 6.4 (driver version 3649) Quantus stopped
at the start with `Quantus OpenCL rejected hash < target`. It starts and mines there again, on every card.

If a card or a driver cannot run the faster code, the miner continues in compatibility mode by itself. On the pool the
release binary ran all four test cards without a rejected share. Take the AMD package (`opencl` in its name on HiveOS,
mmpOS and SMOS); nothing changes in your command line:

```
./suprminer-neptune -a quantus -o stratum+tcp://quantus.suprnova.cc:7071 -u YOUR_QUANTUS_WALLET_ADDRESS.rig1 -p x
```

NVIDIA cards and every other coin (NEB, MCA, PRL, PRL FP8, NOID) and dual mining are unchanged against v1.9.90.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.91)

## v1.9.90 · Fix for AMD cards on Windows that were listed twice

**Fix for AMD cards on Windows.** On Windows systems with Microsoft's "OpenCL and OpenGL Compatibility Pack" installed,
every card appeared a second time in the miner (shown with the vendor "Microsoft"), and MCA stopped at the start with
`InvalidBitWidth: Invalid bit width in input: 128`. The miner now uses only the device of the card's own driver. This
applies to MCA, Quantus and SHA3T on AMD. If you were affected, update; nothing changes in your command line.

Everything else is as in v1.9.89, including the faster MCA on AMD cards (Radeon VII / Instinct MI50 3,700 H/s,
RX 7900 XTX 12,302 H/s, RX 9070 XT 7,261 H/s, RX 7600 XT 4,840 H/s in the built-in benchmark).

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.90)

## v1.9.89 · MCA faster on AMD: Radeon VII class +21 %, RX 7900 XTX and RX 7600 XT +3 %

**MCA (`-a mca`) is faster on AMD cards.** Measured with the release binaries of both versions on the same card,
built-in benchmark, Linux, stock settings:

| GPU | v1.9.88 | v1.9.89 | Gain |
|---|---:|---:|---:|
| RX 7900 XTX | 11,907 H/s | **12,302 H/s** | +3.3 % |
| RX 9070 XT | 7,200 H/s | **7,261 H/s** | +0.8 % |
| RX 7600 XT | 4,681 H/s | **4,840 H/s** | +3.4 % |
| Radeon VII / Instinct MI50 | 3,051 H/s | **3,700 H/s** | +21 % |

Other cards of these families (for example RX 7900 XT, RX 7600, RX 9070, RX 9060 XT and the Vega cards) now start with
the settings of their family as well. The RX 9070 XT also always starts on its fast path now.

On the pool the release binary ran all five test cards without a rejected share. Take the AMD package (`opencl` in its
name on HiveOS, mmpOS and SMOS):

```
./suprminer-neptune -a mca --amd -o stratum+tcp://mca.suprnova.cc:8494 -u YOUR_MCA_ADDRESS.rig1 -p x
```

NVIDIA cards and every other coin (NEB, Quantus, PRL, PRL FP8, NOID), dual mining and Quantus / NEB on AMD are unchanged
against v1.9.88.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.89)

## v1.9.88 · Quantus faster on the smaller RTX 50 cards, on RTX PRO 6000 and on CMP 170HX / A100

**Quantus (`-a quantus`) is faster on every RTX 50 card.** Until now the RTX 5090, RTX 5080 and RTX 5070 Ti were ahead of
the rest of the family. From this version the RTX 5070, RTX 5060 Ti, RTX 5060, the mobile RTX 50 cards and the
RTX PRO 6000 run at the same level. Measured on our pool with an RTX 5070 Ti in the configuration of those cards,
full board power:

| GPU | v1.9.87 | v1.9.88 | Gain |
|---|---:|---:|---:|
| RTX 50 card in the configuration of RTX 5070 / 5060 Ti / 5060 (measured on an RTX 5070 Ti, 350 W) | 721 MH/s | **843 MH/s** | +17 % |

RTX 5090, RTX 5080 and RTX 5070 Ti keep their rates (release binary on our pool: 1,886 MH/s, 1,032 MH/s and 843 MH/s),
and so do RTX 40 and RTX 30 (RTX 4070 Ti SUPER 722 MH/s, RTX 3070 348 MH/s).

**Quantus is faster on CMP 170HX and the other cards of its class (A100, A30).** Measured on our pool on a CMP 170HX,
both versions on the same card: **+17 %**.

**PRL (`-a prl`).** The RTX 5070, RTX 5060 Ti, RTX 5060 and the other RTX 50 cards now mine PRL the way the RTX 5090,
RTX 5080 and RTX 5070 Ti do since v1.9.83, where it brought +3 to +5 % at lower power draw.

NEB, MCA, NOID, dual mining and AMD are unchanged against v1.9.87. The figures were measured on Linux.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.88)

## v1.9.87 · NEB far faster on heavy models, faster Quantus on RTX 30 and RTX 40, PRL FP8 for the revised testnet

**NEB (`-a neb`) is far faster on heavy models.** The NEB rate follows the models of the current block: a new model
starts heavy and gets lighter block by block. On the heavy and middle models v1.9.87 does much more work per second;
on light models it gains a little. Measured with the release binaries on the same card at its full board power, both
versions on the same recorded blocks:

| GPU | Model of the block | v1.9.86 | v1.9.87 | Gain |
|---|---|---:|---:|---:|
| RTX 5090, 600 W | heaviest | 257 MH/s | **366 MH/s** | +42 % |
| RTX 5090, 600 W | heavy | 317 MH/s | **446 MH/s** | +41 % |
| RTX 5090, 600 W | middle | 384 MH/s | **552 MH/s** | +44 % |
| RTX 5090, 600 W | light | 1,550 MH/s | **1,579 MH/s** | +2 % |
| RTX 5080, 400 W | heaviest | 142 MH/s | **222 MH/s** | +56 % |
| RTX 5080, 400 W | heavy | 180 MH/s | **277 MH/s** | +54 % |
| RTX 5080, 400 W | middle | 217 MH/s | **337 MH/s** | +55 % |
| RTX 5080, 400 W | light | 856 MH/s | **860 MH/s** | +0.5 % |
| RTX 4070 Ti SUPER, 285 W | heaviest | 111 MH/s | **123 MH/s** | +10 % |

On the easy models of the live chain the release binary showed 2.06 GH/s on an RTX 5090, 1.18 GH/s on an RTX 5080 and
0.99 GH/s on an RTX 5070 Ti during the tests.

**Quantus (`-a quantus`) is faster on RTX 30 and RTX 40.** Our pool, release binaries, full board power:

| GPU | v1.9.86 | v1.9.87 | Gain |
|---|---:|---:|---:|
| RTX 4070 Ti SUPER, 285 W | 655 MH/s | **721 MH/s** | +10 % |
| RTX 3070, 250 W | 300 MH/s | **349 MH/s** | +16 % |

RTX 50 cards mine Quantus at their v1.9.86 rates: RTX 5090 1,854 MH/s, RTX 5080 1,031 MH/s, RTX 5070 Ti 843 MH/s.

**PRL.** PRL FP8 follows the revised Pearl testnet rules: Pearl v1.6.2 changed the FP8 (certificate V4) proof rules on
its testnets, and this release checks its shares under the rules the testnet uses now (RTX 5090: 347 TH/s on
`prl-test.suprnova.cc:3390`, 66 shares accepted, none rejected). Use this version on FP8 test pools. On today's
scheme (`-a prl` on the main pool) the RTX 5090 gains a little: 432 → 439 TH/s.

MCA, NOID, dual mining and AMD are unchanged against v1.9.86. The figures were measured on Linux.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.87)

## v1.9.86 · NEB faster again on RTX 50, NOID joins dual mining

**NEB (`-a neb`) is faster again on RTX 50 cards.** Measured with the release binaries on the same card at its full
board power, both versions on the same sequence of jobs:

| GPU | v1.9.85 | v1.9.86 | Gain |
|---|---:|---:|---:|
| RTX 5090, 600 W | 1,228 MH/s | **1,250 MH/s** | +1.8 % |
| RTX 5080, 400 W | 658 MH/s | **674 MH/s** | +2.4 % |
| RTX 5070 Ti, 350 W | 551 MH/s | **569 MH/s** | +3.2 % |

The NEB rate follows the models of the current block, so the figure on your rig moves with the chain. Other cards
mine NEB at their v1.9.85 rates.

**New: NOID in dual mining.** NOID can now be one of the two coins on a card, together with NEB, Quantus, PRL or MCA,
and `--dual-split <percent>` divides the card as for the other pairs (the share of the FIRST coin, 10 to 90):

```
./suprminer-neptune -a noid -o stratum+tcp://noid.suprnova.cc:3337 -u YOUR_NOID_ADDRESS.rig1 -p x -aa neb -oo stratum+tcp://neb.suprnova.cc:7804 -uu YOUR_NEB_WALLET_ADDRESS.rig1 -pp x --dual-split 50
```

Measured with the release binary on an RTX 5090 at 600 W, as percent of the rate each coin reaches alone on the
same card:

| Pair | `--dual-split` | First coin | Second coin |
|---|---|---:|---:|
| NOID + NEB | 50 | 50 % | 48 % |
| NOID + NEB | 70 | 70 % | 29 % |
| Quantus + NOID | 50 | 50 % | 50 % |
| PRL (old scheme) + NOID | 50 | 51 % | 44 % |
| MCA + NOID | default | 69 % | 39 % |

**Quantus (`-a quantus`)** gains a little on RTX 5080 and RTX 5070 Ti (1,022 → 1,028 MH/s and 836 → 842 MH/s on our
pool with the release binaries).

MCA, PRL and PRL FP8 mined alone and AMD are unchanged against v1.9.85. The Windows package contains the same NEB
and Quantus kernels; the figures were measured on Linux.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.86)

## v1.9.85 · Faster NEB and Quantus on RTX 50, `--dual-split` for every pair: dual mining with NEB after the hard fork

**NEB (`-a neb`) is faster on RTX 50 cards.** Measured with the release binaries on the same card at its full board
power, both versions on the same sequence of jobs:

| GPU | v1.9.83 | v1.9.85 | Gain |
|---|---:|---:|---:|
| RTX 5090, 600 W | 1,151 MH/s | **1,219 MH/s** | +5.9 % |
| RTX 5070 Ti, 350 W | 539 MH/s | **552 MH/s** | +2.4 % |
| RTX 5080, 400 W | 644 MH/s | **658 MH/s** | +2.1 % |

The NEB rate follows the models of the current block, so the figure on your rig moves with the chain. Other cards
mine NEB at their v1.9.83 rates.

**Quantus (`-a quantus`) is faster on RTX 5090, RTX 5080 and RTX 5070 Ti.** Measured on our pool with the release
binaries, same card and power limit:

| GPU | v1.9.83 | v1.9.85 | Gain |
|---|---:|---:|---:|
| RTX 5090, 600 W | 1,811 MH/s | **1,875 MH/s** | +3.5 % |
| RTX 5080, 400 W | 987 MH/s | **1,022 MH/s** | +3.5 % |
| RTX 5070 Ti, 350 W | 809 MH/s | **837 MH/s** | +3.5 % |

**`--dual-split <percent>` now works for every pair, and you can dual-mine with NEB after the hard fork.** The option
sets how much of the card the FIRST coin (`-a`) gets (10 to 90); the second coin (`-aa`) gets the rest. In v1.9.83 it
was limited to pairs with MCA. Now Quantus + NEB, NEB + PRL and PRL + Quantus are divided the same way:

```
./suprminer-neptune -a quantus -o stratum+tcp://quantus.suprnova.cc:7071 -u YOUR_QUANTUS_WALLET_ADDRESS.rig1 -p x -aa neb -oo stratum+tcp://neb.suprnova.cc:7804 -uu YOUR_NEB_WALLET_ADDRESS.rig1 -pp x --dual-split 50
```

Measured with the release binary on an RTX 5090 at 600 W, as percent of the rate each coin reaches alone on the
same card:

| Pair | `--dual-split` | First coin | Second coin |
|---|---|---:|---:|
| Quantus + NEB | 30 | 30 % | 65 % |
| Quantus + NEB | 50 | 50 % | 47 % |
| Quantus + NEB | 70 | 70 % | 26 % |
| NEB + PRL (old scheme) | 50 | 47 % | 50 % |
| PRL (old scheme) + Quantus | 50 | 51 % | 44 % |
| PRL (old scheme) + Quantus | 70 | 70 % | 24 % |

Since the NEB hard fork (block 30420) every NEB job covers both models, so there are no TESS-only blocks to switch
on any more. In pairs of NEB with Quantus or PRL, `--neb-tess-only` and `--prl-neb-tess-autoswitch` now divide the
card like `--dual-split` (half each unless you set it). Pairs with MCA work as in v1.9.83. To find your best setting,
run the pair for five minutes, work out what each coin earns at its printed rate, then move the split towards the
coin that earns more. `suprminer-neptune -h` and EXAMPLES.md explain it step by step; the start files
`start-dual-quantus-neb` and `start-dual-prl-neb` are updated.

MCA, PRL and PRL FP8 mined alone and AMD are unchanged against v1.9.83. The Windows package contains the same NEB and
Quantus kernels; the figures were measured on Linux.

Downloads: [v1.9.85 release](https://github.com/ocminer/suprminer/releases/tag/v1.9.85).

## v1.9.83 · Faster old-scheme PRL and Quantus on RTX 50, two coins on one card with MCA: you choose the split

**Old-scheme PRL (`-a prlold`, and `-a prl` while a pool sends the old scheme) on RTX 5090, RTX 5080 and RTX 5070 Ti,
Linux.** A new scan for these three cards: more work and less power. Measured on our pool with the release binaries,
same card, same power limit (the card's full board power), v1.9.82 before and v1.9.83 after:

| GPU | v1.9.82 | v1.9.83 | Gain | Power drawn |
|---|---:|---:|---:|---:|
| RTX 5090, 600 W limit | 408.0 TH/s | **419.9 TH/s** | +2.9 % | 550 W → 510 W |
| RTX 5080, 400 W limit | 228.7 TH/s | **239.1 TH/s** | +4.6 % | 391 W → 343 W |
| RTX 5070 Ti, 350 W limit | 188.4 TH/s | **194.0 TH/s** | +3.0 % | 312 W → 264 W |

The miner selects the new scan by itself on these cards when PRL is mined alone; it checks itself at start and
goes back to the v1.9.82 scan if that check does not pass. Shares found in the scan that was running when the pool
updated the job are now sent as well. This applies to the Linux, HiveOS, mmpOS, SMOS and Docker packages; the Windows
package and all other cards mine PRL at their previous rates. PRL FP8 is unchanged (RTX 5090 354 TH/s,
RTX 5080 204 TH/s, RTX 5070 Ti 179 TH/s on the test pool with the release binary).

**Quantus (`-a quantus`) on RTX 5090, RTX 5080 and RTX 5070 Ti.** Measured on our pool with the release binaries,
same card and power limit:

| GPU | v1.9.82 | v1.9.83 | Gain |
|---|---:|---:|---:|
| RTX 5090, 600 W | 1,699 MH/s | **1,751 MH/s** | +3.1 % |
| RTX 5080, 400 W | 961 MH/s | **988 MH/s** | +2.8 % |
| RTX 5070 Ti, 350 W | 784 MH/s | **809 MH/s** | +3.1 % |

The Windows package contains the same Quantus kernels; the figures were measured on Linux.

**New: `--dual-split <percent>` divides the card between the two coins.** When MCA shares a card with Quantus, NEB
or PRL, this one option sets how much of the card the FIRST coin (`-a`) gets; the second coin (`-aa`) gets the rest
(10 to 90). `--dual-split 80` favours the first coin, `--dual-split 20` the second.

```
./suprminer-neptune -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u YOUR_MCA_WALLET_ADDRESS.rig1 -p x -aa quantus -oo stratum+tcp://quantus.suprnova.cc:7071 -uu YOUR_QUANTUS_WALLET_ADDRESS.rig1 -pp x --dual-split 90
```

Without the option the miner picks a default for the pair: MCA 75 % beside Quantus (Quantus needs almost no card
memory), half each beside NEB or PRL. Measured with the release binary on an RTX 5090 at 600 W, as percent of the
rate each coin reaches alone on the same card:

| Pair | Share for MCA | MCA | Other coin |
|---|---|---:|---:|
| MCA + Quantus | 50 % | 59 % | 57 % |
| MCA + Quantus | 75 % (default) | 85 % | 38 % |
| MCA + Quantus | 90 % | 98 % | 26 % |
| MCA + NEB | 25 % | 28 % | 74 % |
| MCA + NEB | 50 % (default) | 52 % | 64 % |
| MCA + NEB | 75 % | 76 % | 41 % |

To find your best setting, run the pair for five minutes, work out what each coin earns at its printed rate, then
move the split towards the coin that earns more and compare. `suprminer-neptune -h` and EXAMPLES.md explain it step
by step.

**NEB beside MCA keeps far more of its speed, and after the NEB hard fork both coins keep mining.** NEB now runs with
its normal batches when MCA is the other coin. Since the fork (block 30420) every NEB attempt covers both models; with
`--neb-tess-only` or the autoswitch and MCA as the other coin the miner now mines both coins together, and
`--dual-split` divides the card. Pairs of NEB with PRL or Quantus behave as in v1.9.82.

**Start files.** New ready-to-edit start files for MCA + Quantus and MCA + NEB (`start-dual-mca-quantus`,
`start-dual-mca-neb`, Windows `.bat` and Linux `.sh`).

NEB, MCA and PRL FP8 mined alone are unchanged against v1.9.82, and so are MCA + PRL without the new option and AMD.
The figures were measured on Linux.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.83)

## v1.9.82 · MCA: faster on RTX 30 and RTX 40, shares sent while a scan runs, no lost work at a new block

**MCA (`-a mca`) on RTX 40 and RTX 30 cards.** These cards now use the kernel family of the RTX 50 cards. Measured
with the release binaries: same card, same power limit (the card's full board power), built-in benchmark, v1.9.81
before and v1.9.82 after:

| GPU | v1.9.81 | v1.9.82 | Gain |
|---|---:|---:|---:|
| RTX 4070 Ti SUPER, 285 W | 12.47 kH/s | **15.39 kH/s** | +23 % |
| RTX 3070, 250 W | 8.45 kH/s | **8.95 kH/s** | +6 % |

The other RTX 30 and RTX 40 cards take the same kernel by class, with their own memory size.

**MCA: shares go to the pool while a scan is running, and a new block is picked up at once.** On RTX 30, RTX 40 and
RTX 50 cards one MCA scan takes between two and four seconds. Until now its shares were sent when the scan had
finished, and at a new block the card first finished the scan it was in. v1.9.82 sends every share as soon as its
round is done and changes to the new block within about 0.2 seconds. Nothing in your command changes; you will see
more accepted shares for the same hashrate display and next to no "job not found" rejects at block changes. The
hashrate display of the RTX 50 cards is unchanged (RTX 5090 37.1 kH/s, RTX 5080 20.1 kH/s,
RTX 5070 Ti 19.2 kH/s).

MCA on AMD, on datacenter cards and in dual mining (MCA + PRL, MCA + Quantus, MCA + NEB) works as before. NEB,
Quantus and PRL are unchanged against v1.9.81. The Windows package contains the same changes; the figures were
measured on Linux.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.82)

## v1.9.81 · NEB after the hard fork: far more work on every combined job, faster Quantus on RTX 50

**NEB hard fork at block 30420 (about 9 December 2026, 15:00 UTC).** From the fork every NEB attempt covers both
models (Kepler and TESS). v1.9.79 and newer mine these combined jobs; v1.9.81 mines them with a new kernel that does far
more work on every job. Update before the fork: the miner follows the pool and changes over by itself, with your
existing command.

**NEB (`-a neb`) on NVIDIA, combined jobs.** Measured with the release binaries: same card, same power limit (the
card's full board power), the same replayed sequence of combined jobs with a model change at every block, credited
work, v1.9.80 before and v1.9.81 after:

| GPU | v1.9.80 | v1.9.81 | Gain |
|---|---:|---:|---:|
| RTX 5090, 600 W | 701 MH/s | **1,282 MH/s** | +83 % |
| RTX 5080, 400 W | 437 MH/s | **668 MH/s** | +53 % |
| RTX 4070 Ti SUPER, 285 W | 340 MH/s | **497 MH/s** | +46 % |
| RTX 3070, 250 W | 151 MH/s | **238 MH/s** | +58 % |

The rate of a combined job moves with the two models of the block, so your display will differ from block to block.
The other RTX 30, RTX 40 and RTX 50 cards take the same kernel by class. The Windows package contains it too; the
figures were measured on Linux. NEB on AMD is unchanged.

**Quantus (`-a quantus`) on desktop RTX 50 cards.** A further kernel step, same card and power limit (measured on
6 December; the release binary showed the same step on a second RTX 5090):

| GPU | v1.9.80 | v1.9.81 | Gain |
|---|---:|---:|---:|
| RTX 5090, 600 W | 1,632 MH/s | **1,698 MH/s** | +4.1 % |
| RTX 5080, 400 W | 928 MH/s | **966 MH/s** | +4.1 % |

The RTX 5070 Ti takes the same kernel. Quantus on the other NVIDIA cards and on AMD is unchanged.

**Old-scheme PRL (`-a prlold`, and `-a prl` while a pool sends the old scheme), Linux.** RTX 5090: 404 → 408 TH/s at
about 36 W less. RTX 4070 Ti SUPER and RTX 3070: about +0.5 %.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.81)

## v1.9.80 · Faster Quantus on RTX 50 and datacenter cards, faster old-scheme PRL on RTX 30 and RTX 40

**NEB hard fork at block 30420 (about 9 December 2026, 15:00 UTC): run v1.9.79 or newer before that block.** v1.9.80
contains the same fork support: it follows the pool and changes over by itself, with your existing command.

**Quantus (`-a quantus`) on NVIDIA.** New kernels for the desktop RTX 50 cards and for datacenter cards. Same card, same
power limit (the card's full board power), v1.9.79 before and v1.9.80 after:

| GPU | v1.9.79 | v1.9.80 | Gain |
|---|---:|---:|---:|
| RTX 5090, 600 W | 1,558 MH/s | **1,630 MH/s** | +4.6 % |
| RTX 5080, 400 W | 883 MH/s | **920 MH/s** | +4.2 % |
| RTX 5070 Ti, 350 W | 721 MH/s | **754 MH/s** | +4.6 % |
| RTX PRO 6000 Blackwell | 1,408 MH/s | **1,696 MH/s** | +20.5 % |
| H100 80 GB | 747 MH/s | **864 MH/s** | +15.7 % |
| CMP 170HX | 287 MH/s | **339 MH/s** | +18.4 % |

The RTX 50 rows were measured with the release binaries. The three datacenter rows were measured live on our pool on
5 December with a development build that contains the same kernels; every other card of the same class (A100, H200 and
the other Ampere and Hopper datacenter cards) selects the same kernel by itself. The Windows package contains the same Quantus kernels; the figures were measured on Linux.

**Old-scheme PRL (`-a prlold`, and `-a prl` while a pool sends the old scheme) on RTX 30 and RTX 40 cards, Linux.**
Measured on our pool with the release binaries, same card and power limit:

| GPU | v1.9.79 | v1.9.80 | Gain |
|---|---:|---:|---:|
| RTX 3070, 250 W | 79.1 TH/s | **82.7 TH/s** | +4.6 % |
| RTX 4070 Ti SUPER, 285 W | 169.6 TH/s | **176.9 TH/s** | +4.3 % |

The other RTX 30 and RTX 40 cards take the same path by class. This applies to the Linux, HiveOS, mmpOS, SMOS and Docker
packages; the Windows package mines PRL at its previous rates. Found proofs are also written out faster on every card.

**PRL FP8 fork.** `-a prl` already mines the FP8 scheme and switches by itself when the pool does. Test it today on our
FP8 test pool: https://prl-test.suprnova.cc (RTX 5090 363 TH/s, RTX 5080 204 TH/s, RTX 5070 Ti 180 TH/s at full board
power, measured on 6 December).

**Dual mining.** One card can mine two coins: PRL + NEB, Quantus + NEB, MCA + PRL, MCA + Quantus. Start files for the
common pairs are in every package; the [EXAMPLES section of the README](https://github.com/ocminer/suprminer#examples--start-files-for-every-coin-and-for-dual-mining) lists the command lines.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.80)

## v1.9.79 · Ready for the NEB hard fork, start files for every coin, faster old-scheme PRL on RTX 30 and RTX 40

**NEB hard fork at block 30420 (about 9 December 2026, 15:00 UTC): update before that block.** From block 30420 every NEB
attempt uses both models. Suprminer v1.9.79 follows the pool and changes over by itself at the fork block, on NVIDIA and
AMD cards, with your existing command. Earlier versions stop finding NEB shares at that block. After the fork the miner
shows the rate of the new attempts, which is a new scale: compare it with other cards after the fork, not with figures
from before. In dual mining, `--neb-tess-only` and `--prl-neb-tess-autoswitch` switch themselves off from the fork block
and NEB keeps the card; the other dual pairs (for example MCA + PRL) run as before.

**Start files.** The Linux and Windows packages now contain ready start files for NEB, PRL, Quantus and MCA and for dual
mining (PRL + NEB, Quantus + NEB, MCA + PRL): open one, replace the wallet address, save, start. The
[EXAMPLES](#examples--start-files-for-every-coin-and-for-dual-mining) section above lists every file and its command line.
For two coins in one miner the second coin takes `-aa -oo -uu -pp`; the miner now says so when `-a`, `-o`, `-u` or `-p`
is given twice.

**Old-scheme PRL (`-a prlold`, and `-a prl` while a pool sends the old scheme) on RTX 30 and RTX 40 cards, Linux.**
Measured on our pool with the release binaries, same card and power limit, v1.9.78 before and after v1.9.79:

| GPU | v1.9.78 | v1.9.79 | Gain |
|---|---:|---:|---:|
| RTX 3070, 240 W | 73.9 TH/s | **77.2 TH/s** | +4.5 % |
| RTX 4070 Ti SUPER, 285 W | 166.9 TH/s | **169.3 TH/s** | +1.4 % |

The other RTX 30 and RTX 40 cards take the same path by class. This applies to the Linux, HiveOS, mmpOS, SMOS and Docker
packages; the Windows package mines PRL at its v1.9.78 rates.

[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.79)

## v1.9.78 · MCA and NEB: tuned settings for more NVIDIA cards

Suprminer v1.9.78 extends automatic tuning to more NVIDIA and AMD cards. Use your existing command.

**MCA on RTX 30 and RTX 50 reference cards.** We measured the previous settings for unlisted cards and the family settings on three reference cards, using the same power limit for each pair.

| GPU | Previous settings | Family settings | Gain |
|---|---:|---:|---:|
| RTX 3070, 240 W | 6,790 H/s | **7,936 H/s** | +16.9 % |
| RTX 5070 Ti, 350 W | 15,688 H/s | **19,201 H/s** | +22.4 % |
| RTX 5080, 400 W | 16,594 H/s | **20,105 H/s** | +21.2 % |

**NEB on RTX 30 and RTX 40 cards.** On the RTX 3070 reference card the family settings ran the same recorded blocks at 292.5 MH/s on Kepler (previous settings 291.8) and 1,661 MH/s on TESS (previous settings 1,175, +41.3 %).

**PRL FP8** now recognizes other NVIDIA Hopper cards, including H800. **AMD:** NEB extends its Radeon RX 7900 settings across Navi 31. Quantus Vulkan extends its tuned settings to compatible Navi 31, 32 and 33 cards using RADV.

These reference cards already had tuned settings. Additional RTX 40 models, RTX 50 models with at least 30 GiB of VRAM, Hopper models and Radeon models beyond the reference boards were checked in software. Rates on those cards await hardware measurements. Share your card, power limit and hashrate on Discord. If a borrowed NEB or MCA profile fails its startup check, Suprminer retries with the previous settings.
[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.78)

## v1.9.77 · Faster old-scheme PRL on more RTX 30, 40 and 50 cards

Suprminer v1.9.77 extends automatic old-scheme PRL tuning to RTX 30, 40 and 50 cards that previously had no dedicated settings. This includes the RTX 3080, 3090, 4080, 4090, 5070 and 5060 Ti. Use your existing command with `-a prlold` or `-a prl` on a pool that sends old-scheme jobs.

We measured the previous settings and the family settings on three reference cards, using the same build and the same power limit for each pair.

| GPU | Previous settings | Family settings | Gain |
|---|---:|---:|---:|
| RTX 3070, 240 W | 62.9 TH/s | **73.8 TH/s** | +17.3 % |
| RTX 4070 Ti SUPER, 285 W | 128.0 TH/s | **165.2 TH/s** | +29.1 % |
| RTX 5090, 600 W limit | 392.6 TH/s at 600 W | **404.5 TH/s** at 574 W | +3.0 % |

These reference cards already had tuned settings. Rates on additional models will vary. Share your card, power limit and hashrate on Discord. If a card fails the start-up check, Suprminer retries automatically. Set `PEARL_IMMA=0` to select compatibility mode manually.

MCA keeps its pool connection active while NEB is mining a TESS block in dual mode.
[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.77)

## v1.9.76 · Two coins on one card: NEB gets every TESS block, with Quantus, MCA or PRL

**`--neb-tess-only` in dual mining.** On NVIDIA cards, mine a second coin on the card and let NEB take the whole card for
every TESS block:
the other coin mines during NEB's Kepler blocks, hands the card over when a TESS job arrives and gets it back afterwards.
This now works with Quantus and MCA as well as PRL; both pools stay connected the whole time.

```
suprminer-neptune -a quantus -o stratum+tcp://quantus.suprnova.cc:7071 -u YOUR_QUANTUS_ADDRESS.rig -p x \
                  -aa neb -oo stratum+tcp://neb.suprnova.cc:7804 -uu YOUR_NEB_ADDRESS.rig -pp x --neb-tess-only
```

Measured live on the pools on Linux with the release build:

| GPU | Partner coin | Its rate between the TESS blocks | NEB on the TESS blocks, mean per block | Hand-over |
|---|---|---:|---:|---:|
| RTX 5090, 600 W | Quantus | 1.56 GH/s | 11.5 GH/s | 3 to 14 ms |
| RTX 5080, 400 W | Quantus | 0.88 GH/s | 5.4 GH/s | 3 to 12 ms |
| RTX 5090, 600 W | MCA | 17.6 kH/s | 10.5 GH/s | 0 to 304 ms |

Hand-over is the time until the other coin has left the card; a TESS block with a model the card has not prepared yet
starts later (once 1.5 s on the RTX 5080). In the 10-minute Quantus runs the pools accepted 48 of 48
Quantus and 9 of 10 NEB shares on the RTX 5090 (six TESS blocks, four of them at 12.8 GH/s) and 38 of 38 Quantus and 15 of 16
NEB shares on the RTX 5080. `--prl-neb-tess-autoswitch` (PRL + NEB) works as before and is also accepted as
`--neb-tess-autoswitch`.

**PRL (old scheme) needs far less CPU.** The miner no longer keeps a CPU core busy per card while it mines `-a prlold`
(or `-a prl` on a pool that still sends the old scheme): an RTX 4070 Ti SUPER now uses 6 % of one core, and an RTX 5080
and an RTX 3070 together in one process use 6 %, at the hashrate of v1.9.75. Rigs with many cards and a small CPU benefit most.

Everything else is unchanged from v1.9.75.
[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.76)

## v1.9.75 · MCA on AMD: 2.6× to 3.2× the rate

MCA (MercaHash V2, `-a mca`) is much faster on AMD cards (OpenCL). 20-batch Linux benchmarks (`--mca-test`) with default
miner settings; each card passed the CPU reference checks before timing:

| GPU | v1.9.74 | v1.9.75 | Gain | Mean board draw on the pool |
|---|---:|---:|---:|---:|
| Radeon RX 7900 XTX | 4,390 H/s | **11,434 H/s** | +160 % | 306 W |
| Radeon RX 7600 XT | 1,441 H/s | **4,672 H/s** | +224 % | 162 W |
| Radeon Instinct MI50 | 1,118 H/s | **3,085 H/s** | +176 % | 159 W |

Live on the pool with the release build: the RX 7900 XTX had 43 of 43 shares accepted in 10 minutes at 11,283 H/s; an
RX 7600 XT and an Instinct MI50 together in one miner process had 83 of 83 accepted in 10 minutes (4,663 and 3,055 H/s).

Nothing to configure: pool, wallet and start command stay as they are.

```
suprminer-neptune -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u YOUR_MCA_ADDRESS.rig -p x
```

No tuning is required: the miner sets itself up per card at start, and the start-up line shows the mode in use. If a
card or driver cannot run the fast modes, the miner continues in compatibility mode instead of stopping
(`MCA_PACKED=0` selects that mode by hand).

NVIDIA and all other algorithms are unchanged from v1.9.74. The AMD figures are Linux measurements.
[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.75)

## v1.9.74 · NEB: more work in every block, `--neb-tess-only`, PRL FP8 on RTX 40

**NEB, measured per block.** A NEB TESS block lasts only a few seconds (about 4 s in the middle, often 1 s). What you earn
follows the rate over each whole block, from the first millisecond. v1.9.74 raises exactly that on the RTX 5090 and the
RTX 5070 Ti. Recorded mainnet block sequences with their real durations were replayed against v1.9.73, every share checked:

| GPU | Replayed blocks | Kepler, mean per block | TESS, mean per block |
|---|---|---:|---:|
| RTX 5090, 600 W | six block pairs, one Kepler model | 1,049 → 1,198 MH/s (+14.2 %) | 9,925 → 12,015 MH/s (+21.1 %) |
| RTX 5090, 600 W | six block pairs, new models in every block | level | 8,954 → 11,139 MH/s (+24.4 %) |
| RTX 5070 Ti, 350 W | six block pairs, one Kepler model | 516 → 531 MH/s (+2.9 %) | 3,216 → 5,674 MH/s (+76.4 %) |
| RTX 5070 Ti, 350 W | six block pairs, changing models | 404 → 404 MH/s | 4,555 → 5,739 MH/s (+26.0 %) |

The gain depends on the Kepler model the network is using; with other models these two cards already started every block at
full speed and stay as they were. Live on the pool, an RTX 5090 mined 16 TESS blocks in 20 minutes at 11.7 GH/s mean per
block, blocks of 1.0 to 1.3 s included.

**New: `--neb-tess-only`.** NEB mines only the TESS blocks. During every Kepler block the miner pauses completely and the
card idles; the model of the next TESS block is prepared ahead, so every TESS block starts at once.

```
suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u <YOUR_NEB_ADDRESS>.rig1 -p x --neb-tess-only
```

| GPU | TESS blocks | Between the TESS blocks |
|---|---:|---|
| RTX 5090, 600 W | 12.0 GH/s | idle, about 65 W |
| RTX 5070 Ti, 350 W | 5.3 GH/s | idle, about 19 W |
| RTX 3070, 240 W | 2.0 GH/s | idle, about 17 W |

Measured live on the pool in runs of 10 to 12 minutes; the first batch of a TESS block starts a few milliseconds after its job.

**PRL + NEB autoswitch (`--prl-neb-tess-autoswitch`).** In our RTX 5090 tests PRL handed the card to NEB in 0 to 1 ms and
the first NEB batch usually started within 3 ms of the TESS job.

**PRL FP8 on RTX 40.** `-a prl` now also mines the PRL FP8 scheme on RTX 40 cards. The shares are computed exactly as the
network verifies them: an RTX 4070 Ti SUPER averaged 2.1 TH/s with 53 of 53 shares accepted on the FP8 pool in 10 minutes. This is
the first implementation for these cards; while a pool still serves the old scheme, `-a prl` follows it at the card's usual
rate, as before.

**Help.** `suprminer-neptune -h` now lists all options in groups, with sections for two coins on one card and for TESS-only.
[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.74)

## v1.9.73 · PRL the whole time, NEB only on the TESS blocks: `--prl-neb-tess-autoswitch`

NEB alternates between Kepler blocks and TESS blocks. With `--prl-neb-tess-autoswitch` one card mines **PRL during
every Kepler block** and gives its **whole power to NEB for every TESS block**. NEB never mines a Kepler block in
this mode. Both pools stay connected and the card changes side by itself.

```
suprminer-neptune \
  -a  neb    -o  stratum+tcp://neb.suprnova.cc:7804   -u  <YOUR_NEB_ADDRESS>.rig1   -p  x \
  -aa prlold -oo stratum+tcp://prl.suprnova.cc:3373   -uu <YOUR_PRL_ADDRESS>.rig1   -pp x \
  --prl-neb-tess-autoswitch
```

What the miner does with this switch:

- A TESS job arrives: PRL leaves the card in **0 to 2 ms** and the first NEB batch runs **11 to 15 ms** after the job.
- The Kepler job arrives: the card goes straight back to PRL.
- While PRL mines, NEB prepares the model of the next TESS block, so the TESS block starts at full speed.
- PRL sizes itself so that NEB's TESS table fits beside it, on 16 GB and 8 GB cards too
  (`--dual-neb-vram-mb` sets the memory left to NEB, default 10500 MiB).
- Both PRL schemes work (`-aa prlold`, `-aa prl`), on one card or on a whole mixed rig in one process.
- Without the switch, `-a` / `-aa` mines both coins at the same time, as before. For PRL + NEB use the switch.

**Measured live on the pools with the switch** (stock clocks, Linux, each card's power limit as listed):

| GPU | Power limit | PRL during Kepler blocks | NEB during TESS blocks |
|---|---:|---:|---:|
| RTX 5090 | 600 W | 404 TH/s | 11.3 to 12.3 GH/s |
| RTX 5080 | 400 W | 223 TH/s | 6.3 to 7.2 GH/s |
| RTX 5080 | 360 W | 215 TH/s | 6.6 to 7.0 GH/s |
| RTX 5070 Ti | 350 W | 184 TH/s | 5.3 to 5.4 GH/s |
| RTX 3070 | 240 W | 72 TH/s | 1.8 to 2.1 GH/s |

The TESS rate depends on the model of the block. One process on an RTX 5080 and an RTX 3070 together ran 15 minutes
with 46 PRL and 40 NEB shares accepted and none rejected.

**A power limit per coin.** PRL has the card most of the time, the TESS blocks are short. `--dual-prl-power <W>` sets a
board power limit while PRL mines and returns to the card's own limit (or `--dual-neb-power <W>`) for the TESS blocks.
It needs the right to set power limits (run as root).

| GPU | Options | PRL during Kepler blocks | NEB during TESS blocks |
|---|---|---:|---:|
| RTX 5080 (card limit 400 W) | `--dual-prl-power 280` | 202 TH/s at 280 W | 6.7 GH/s at 393 W |
| RTX 5090 (card limit 600 W) | `--dual-prl-power 450` | 348 TH/s at 452 W | 11.4 to 12.3 GH/s |

**Rates per power limit**, to choose your own setting (PRL on the pool; NEB TESS model of block 21,365 replayed, every
share checked):

| GPU | Limit | PRL | NEB TESS |
|---|---:|---:|---:|
| RTX 5080 | 400 W | 228.7 TH/s | 7.33 GH/s |
| RTX 5080 | 360 W | 220.9 TH/s | 7.07 GH/s |
| RTX 5080 | 320 W | 213.1 TH/s | 6.81 GH/s |
| RTX 5080 | 280 W | 205.0 TH/s | 6.45 GH/s |
| RTX 5080 | 250 W | 198.2 TH/s | 6.17 GH/s |
| RTX 5070 Ti | 350 W | 188.4 TH/s | 5.49 GH/s |
| RTX 5070 Ti | 300 W | 185.3 TH/s | 5.36 GH/s |
| RTX 5070 Ti | 270 W | 178.3 TH/s | 5.67 GH/s |
| RTX 5070 Ti | 250 W | 174.5 TH/s | 5.51 GH/s |
| RTX 3070 | 240 W | 76.3 TH/s | 2.02 GH/s |
| RTX 3070 | 200 W | 72.2 TH/s | 1.91 GH/s |
| RTX 3070 | 180 W | 69.3 TH/s | 1.83 GH/s |
| RTX 3070 | 160 W | 65.6 TH/s | 1.74 GH/s |

Also in v1.9.73 for NEB alone: RTX 5070 Ti Kepler +0.4 % on two recorded models (490.3 to 492.4 MH/s and 484.2 to
486.5 MH/s); RTX 3070 TESS +3.7 % to +5.8 % on the recorded model of block 21,365.
[Release notes and downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.73)

## GPU dual-mining — two algorithms in one process

Mine a second GPU algorithm alongside the first from a single process. The **primary** algorithm
uses `-a/-o/-u/-p`; the **secondary** uses the doubled flags `-aa/-oo/-uu/-pp` (long forms
`--algo2 / --pool2 / --wallet2 / --pass2`). Each algorithm connects to its **own pool** and submits
its **own shares** independently. Either side can be NEB, PRL, old PRL, Quantus, or MCA (MercaHash V2).

**Example — NEB as the primary algorithm, Quantus as the secondary:**

```
suprminer-neptune \
  -a  neb     -o  stratum+tcp://neb.suprnova.cc:7804      -u  neb1qexamplenebwalletaddr00000000000000000000000.rig1  -p  x \
  -aa quantus -oo stratum+tcp://quantus.suprnova.cc:7071  -uu qzexamplequantuswalletaddr11111111111111111.rig1       -pp x
```

How to read it:

| Primary (NEB) | Secondary (Quantus) | Meaning |
|---|---|---|
| `-a neb` | `-aa quantus` | which algorithm |
| `-o  stratum+tcp://neb.suprnova.cc:7804` | `-oo stratum+tcp://quantus.suprnova.cc:7071` | which pool |
| `-u  neb1qexample….rig1` | `-uu qzexample….rig1` | your payout address + worker name |
| `-p  x` | `-pp x` | pool password (usually `x`) |

Replace the two example wallets with your own NEB and Quantus addresses, and give each rig a distinct
worker name (the part after the `.`). The example pools are Suprnova's own: NEB `neb.suprnova.cc:7804`
and Quantus `quantus.suprnova.cc:7071`.

## Suprminer v1.9.72 · MCA faster on NVIDIA, MCA in GPU dual mining

MCA (MercaHash V2, `-a mca`) gained 98% to 209% across the NVIDIA cards below. Linux benchmarks
(`--mca-test`), kH/s per card at stock clocks, MCA mining on its own:

| GPU | v1.9.71 (kH/s) | v1.9.72 (kH/s) | Gain |
|---|---:|---:|---:|
| RTX 5090 32 GB | 16.49 | **37.2** | +125% |
| RTX 5080 16 GB | 9.14 | **20.1** | +120% |
| RTX 5070 Ti 16 GB | 8.66 | **19.2** | +122% |
| RTX 3070 8 GB | 3.71 | **8.48** | +128% |
| RTX PRO 6000 Blackwell Server Edition 96 GB | 19.35 | **38.4** | +98% |
| A100 SXM4 80 GB | 10.55 | **32.6** | +209% |
| H100 80 GB | 17.74 | **44.2** | +149% |

The RTX 5080, RTX 5070 Ti and RTX 3070 used the Linux release binary. The RTX 5090 and RTX PRO 6000 used release candidates. A100 and H100 results come from development builds. AMD (OpenCL) rates are unchanged from v1.9.71.
The miner picks the right mode for each card by itself; no options are needed.

Single mining is used as before:

```
suprminer-neptune -a mca -o stratum+tcp://mca.suprnova.cc:8494 -u YOUR_MCA_ADDRESS.rig -p x
```

**New: MCA in GPU dual mining** (NVIDIA CUDA). Pair MCA with PRL, NEB or Quantus in either order;
each coin uses its own pool and payout address. In a pair MCA uses 50% of the free GPU memory
by default; change the share with `--dual-mca-vram PERCENT` (10 to 90).

```
suprminer-neptune \
  -a  mca -o  stratum+tcp://mca.suprnova.cc:8494 -u  YOUR_MCA_ADDRESS.rig -p  x \
  -aa prl -oo stratum+tcp://prl.suprnova.cc:3373 -uu YOUR_PRL_ADDRESS.rig -pp x
```

On one 16 GB RTX 5070 Ti, the pools accepted all 11 MCA shares and all 25 PRL shares in a three-minute Linux test.

The Windows build keeps its MCA pool connection during quiet periods.
[Download v1.9.72](https://github.com/ocminer/suprminer/releases/tag/v1.9.72) · [MCA pool](https://mca.suprnova.cc) · [Discord](https://discord.gg/29RHZwvVPN)

## Suprminer v1.9.69 · Faster PRL FP8 and lower host memory

PRL FP8 (PearlHash) is faster on every Blackwell card: it gained 1.38% on the RTX 5090, 1.17% on the RTX 5080, 2.49% on the RTX 5070 Ti and 1.31% on the RTX PRO 6000 Blackwell, A/B/A bracketed on the public PRL pool at stock clocks with 0 rejected. Each mining worker also uses about 2 GiB less system memory, so eight workers fit under 4 GB of RAM. [PRL FP8 measurements](docs/benchmarks/suprminer-1.9.69.md) · [Downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.69)

## Suprminer v1.9.68 · Faster NEB and Quantus

The Radeon RX 9070 XT reached 200.3 MH/s on Quantus, up 24.8% from 160.5 MH/s with v1.9.66 in two 50-second Linux pool runs. On four matched NEB Kepler blocks, the RTX 5090 gained 4.35% and the RTX 5070 Ti gained 4.55% against v1.9.64. [Kepler, TESS and Quantus measurements](docs/benchmarks/suprminer-1.9.68.md) · [Downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.68)

## Suprminer v1.9.66 · faster Neptune (NPT) on NVIDIA

Neptune Cash is up to 31.4% faster on NVIDIA. Against v1.9.64 on the same card and job, at the same power limit, we measured +27.7% on the RTX 5090, +30.4% on the RTX 5080, +31.4% on the RTX 5070 Ti and +19.8–19.9% on two RTX 3070s. NVIDIA Ampere and newer are supported. Neptune now has the same protection as our other modern kernels, and the download is smaller.

| GPU | Power limit | NPT v1.9.64 (MH/s) | NPT v1.9.66 (MH/s) | Change |
|---|---|---|---|---|
| RTX 5090 | 600 W | 441.59 | 563.88 | +27.7% |
| RTX 5080 | 400 W | 234.98 | 306.50 | +30.4% |
| RTX 5070 Ti | 350 W | 190.62 | 250.54 | +31.4% |
| RTX 3070 | 250 W | 82.46 | 98.81 | +19.8% |

Other cards run the same NEB and other-algorithm code as v1.9.64. [Before-and-after measurements](docs/benchmarks/npt-1.9.66.md)

## Suprminer v1.9.64 · faster NEB TESS starts on NVIDIA

On Linux, the RTX PRO 6000 Blackwell Server Edition and RTX 4070 Ti SUPER do more work at the start of TESS blocks. The RTX 5070 Ti reached its faster TESS rate in both starting states tested. Figures compare the new default with the v1.9.63 setting on the same cards.

| GPU and test | TESS work | Overall result |
|---|---:|---|
| RTX PRO 6000 Blackwell Server Edition, 8 cards, 44 live blocks | +3.3% | About +1.5% expected blocks across Kepler and TESS, weighted by difficulty |
| RTX 4070 Ti SUPER, 285 W, 8 replayed Kepler/TESS pairs | +40.92% | +31.31% work across the pairs |
| RTX 5070 Ti, 350 W, replayed Kepler/TESS pair | +2.7% in the first 15 s when v1.9.63 had its slower start | Kepler +0.4% over 45 s |

Four PRO 6000s ran each setting and the groups swapped halfway through. The 4070 Ti SUPER ran eight recorded pairs at 15 seconds each for Kepler and TESS. Including the initial cold TESS block, it gained 29.30% across the full replay. All 27,740 shares on that card verified. [Before-and-after measurements](docs/benchmarks/neb-1.9.64-fleet.md)

To try the new setting on another NVIDIA card, use `NEB_LAB_TESS_PREVIEW=1`.

## Suprminer v1.9.63 · faster NEB Kepler on RTX 50 cards and the RTX 3070

**NEB.** Kepler is faster on RTX 5090, RTX 5080, RTX 5070 Ti and RTX 3070. TESS stays level. Recorded pool
models of 27 November 2026 were replayed on Linux at each card's maximum board power limit, 45 s of Kepler
followed by 15 s of TESS; every share was verified on the CPU.

| GPU | Power limit | Kepler 13038 (MH/s) | TESS 13039 (GH/s) |
|---|---:|---:|---:|
| RTX 5090 | 600 W | 512.7 → 643.2 (+25.5%) | 10.7 |
| RTX 5080 (PCIe ×16) | 400 W | 356.8 → 397.2 (+11.3%) | 5.7 |
| RTX 5080 (PCIe ×1 riser) | 400 W | 366.7 → 402.8 (+9.8%) | 5.66 → 5.71 (+0.9%) |
| RTX 5070 Ti | 350 W | 297.5 → 334.3 (+12.4%) | 4.46 → 4.47 (+0.3%) |
| RTX 3070 | 250 W | 85.2 → 95.0 (+11.5%) | 1.49 → 1.50 (+0.2%) |

Left of each arrow is v1.9.62, right is v1.9.63, on the same card. The Kepler hashrate depends on the model of
the block, and so does the gain: [29 more Kepler models](docs/benchmarks/neb-1.9.63-fleet.md) of the same day
range from no change to +23%. Other cards run the same NEB code as v1.9.62.
On the RTX 5090 part of the gain on lighter Kepler models needs about 20 GiB of free system memory and a
PCIe link of ×8 or wider. The work in the first seconds of a TESS block can differ by up to about 3% between
runs, as in v1.9.62. The figures are from Linux.

## Suprminer v1.9.62 · faster NEB block starts on RTX 50 cards, faster PRL on the RTX 5090

**NEB.** On Linux, RTX 5090, RTX 5080 and RTX 5070 Ti do more work in the opening seconds of TESS.
RTX 5080 and RTX 5070 Ti also recover Kepler performance on the next block. Eight recorded pool blocks (12352 to 12359) were replayed with their
original announcement times; shares were counted at a fixed difficulty and each one was verified on the CPU.

| GPU | Power limit | First 5 s of three new TESS models (shares) | TESS work (Ghash) | Kepler work (Ghash) | All shares, Kepler + TESS |
|---|---:|---:|---:|---:|---:|
| RTX 5090 | 600 W | 1,406 → 1,941 (+38.1%) | 538.3 → 572.8 (+6.4%) | 57.35 → 57.33 (0.0%) | 8,833 → 9,334 (+5.7%) |
| RTX 5080 (PCIe ×16) | 400 W | 358 → 1,017 (+184.1%) | 239.4 → 310.5 (+29.7%) | 22.29 → 31.22 (+40.0%) | 3,803 → 5,147 (+35.3%) |
| RTX 5070 Ti | 350 W | 300 → 796 (+165.3%) | 200.5 → 255.6 (+27.5%) | 23.90 → 26.23 (+9.7%) | 3,281 → 4,161 (+26.8%) |

Left of each arrow is v1.9.61, right is v1.9.62. Hashrate varies with the block; [per-block figures](docs/benchmarks/neb-1.9.62-fleet.md).
Other cards run the same NEB code as v1.9.61. `--disable-neb-tess-predictions` turns off the faster TESS start.
The Windows build keeps the v1.9.61 NEB behaviour on these cards, apart from one RTX 5080 change that has not been measured on Windows.

**PRL (old scheme).** RTX 5090: same-card A/B/B/A on the pool at 600 W,
395.8 to 409.7 TH/s (+3.5%), 123 accepted shares, none rejected.

## Suprminer v1.9.61 · SVY mining, smaller PRL shares, faster NEB on RX 9070 XT

**New: SVY (Solvyren).** `-a svy` mines the SMW-16/2048 proof of work on NVIDIA cards. One process
runs every card of a rig.

| GPU | Power limit | SVY (MH/s) |
|---|---:|---:|
| RTX 5090 | 600 W | 3.80–3.91 |
| RTX 5080 | 400 W | 2.02–2.09 |
| RTX 4070 Ti SUPER | 285 W | 1.49–1.51 |
| RTX 3070 | 250 W | 0.74–0.75 |
| CMP 170HX | 250 W, shared with another workload | 0.87–0.90 |

Linux, 70 to 90 second pool runs on `svy.suprnova.cc`, every share checked on the CPU, 0 rejected.

```sh
./suprminer-neptune -a svy -o stratum+tcp://svy.suprnova.cc:8484 -u YOUR_SVY_ADDRESS.rig1 -p x
```

**NEB on Radeon RX 9070 XT.** At 280 W on the same recorded models, Kepler rose from 235.0 to
**285.5 MH/s (+21.5%)** and TESS from 932.9 to **1,390.5 MH/s (+49.0%)** against v1.9.60. A pool run
measured +31.5% on Kepler with no invalid shares. Hashrate varies with the block, and some Kepler
models still run at the v1.9.60 rate. Other Radeon cards keep their v1.9.60 code path.

**PRL.** The miner negotiates zstd or gzip proof compression with the pool: a share shrinks from
about 177 KB to 1.4 KB (zstd) or 3.6 KB (gzip). Same-card before and after at full board power:

| GPU | Power limit | Before (TH/s) | v1.9.61 (TH/s) | Change |
|---|---:|---:|---:|---:|
| RTX 5090 | 600 W | 381.5 | 393.5 | +3.1% |
| RTX 5080 | 400 W | 224.3 | 226.8 | +1.1% |
| RTX 3070 | 250 W | 76.1 | 77.8 | +2.2% |

The NVIDIA Linux build also contains the PCIe ×1 handling of the v1.9.60 Linux hotfix.
[All v1.9.61 results](docs/benchmarks/suprminer-1.9.61.md) · [CSV](docs/benchmarks/suprminer-1.9.61.csv) · [All downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.61)

## Suprminer v1.9.60 · Faster NEB on NVIDIA and AMD up to +35%

- **AMD** · RX 7900 XTX · **+131.1% on Kepler 10464** and **+45.1% on TESS 10669** in 50-second tests.
- **NVIDIA** · RTX 5070 Ti · **+38.7% on Kepler 9098** and **+14.1% on TESS**.

Both compared with v1.9.59 at 350 W.

### v1.9.60 · Measured MH/s

Linux, 60 seconds per block at full power.

| GPU | Power limit | Kepler 9266 (MH/s) | TESS 9317 (MH/s) |
|---|---:|---:|---:|
| RTX 5090 | 600 W | 1,208.90 | 8,034.94 |
| RTX 5080 (PCIe ×16) | 400 W | 642.92 | 4,047.62 |
| RTX 5080 (PCIe ×1) | 400 W | 617.24 | 4,081.40 |
| RTX 5070 Ti | 350 W | 485.40 | 3,514.87 |
| RTX 4070 Ti SUPER | 285 W | 451.18 | 3,138.99 |
| RTX 3070 | 250 W | 224.83 | 928.06 |
| RX 9070 XT | 340 W | 348.80 | 1,961.41 |
| RX 7900 XTX | 350 W | 370.84 | 1,880.43 |

### Datacenter and other cards

Average rates, Kepler / TESS.

| GPU | Power limit | Kepler (MH/s) | TESS (MH/s) |
|---|---:|---:|---:|
| A100 SXM4 80 GB | 400 W | 410 | 3,300 |
| H100 80 GB | 700 W | 860 | 8,600–8,800 |
| RTX PRO 6000 | 600 W | 780 | 9,500–9,900 |
| V100 16 GB | 300 W | 340 | 2,100 |
| CMP 170HX | 300 W | 167 | 1,840 |
| RX 7600 XT | 165 W | 120 | 675.41 |
| Instinct MI50 | 225 W | 90 | 566.35 |

**0% NEB miner fee · 1% Suprnova PPLNS pool fee.** NVIDIA CUDA · AMD OpenCL. Linux, Windows, HiveOS, mmpOS, SMOS and Docker.

[Linux hotfix](https://github.com/ocminer/suprminer/releases/download/v1.9.60/suprminer-1.9.60-linux-x86_64-hotfix.1.tar.gz) · [Hotfix SHA-256](https://github.com/ocminer/suprminer/releases/download/v1.9.60/suprminer-1.9.60-linux-x86_64-hotfix.1.tar.gz.sha256) · [All downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.60) · [Measurements](docs/benchmarks/neb-1.9.60-fleet.md) · [CSV](docs/benchmarks/neb-1.9.60-fleet.csv) · [Pool](https://neb.suprnova.cc/) · [Discord](https://discord.gg/29RHZwvVPN)

### Linux NVIDIA rigs with PCIe risers

For full NEB performance, use a fast PCIe ×16 connection. A full-length riser can negotiate ×1, and Kepler may run slower there. The Linux hotfix applies the compatibility setting automatically when the card or an upstream bridge reports ×1. Wider or unknown links keep the usual behavior.

If Kepler is unexpectedly slow on a known ×1 riser, or Linux cannot read the link width, run this in the shell that starts the miner, then launch it with your usual command.

```sh
export NEB_TRIPLE_POLICY=keep
```

The override applies to all GPUs in that miner process. On mixed rigs, launch the affected GPU separately with `-d`. Wide-link GPUs can lose Kepler performance with the override. Run `unset NEB_TRIPLE_POLICY` and restart to restore automatic selection.

## Suprminer v1.9.59 · Faster NEB mining on AMD

Both Kepler and TESS run faster on the three AMD cards we tested. These Linux measurements compare v1.9.58 with v1.9.59 on the same card, trained model and share target. Rates are in MH/s.

| GPU | Power allowance | Kepler 7652 · v1.9.58 → v1.9.59 | Gain | TESS 7653 · v1.9.58 → v1.9.59 | Gain |
|---|---:|---:|---:|---:|---:|
| RX 7900 XTX | 350 W | 18.86 → **30.78** | +63.21% | 982.61 → **1,085.72** | +10.49% |
| RX 7600 XT | 165 W | 5.52 → **12.91** | +133.71% | 321.69 → **375.41** | +16.70% |
| Instinct MI50 | 225 W | 5.61 → **9.75** | +73.62% | 342.55 → **366.35** | +6.95% |

Rates vary as the chain trains its models. On a second pair at heights 7948/7949, the RX 7900 XTX reached **239.46 MH/s on Kepler (+8.83%)** and **1,377.44 MH/s on TESS (+9.97%)**. The XTX also submitted 25 accepted shares across both models on the live Suprnova pool, with zero rejects. This release updates RX 9070 XT detection. The v1.9.59 tests covered Linux. For measured RX 9070 XT rates, see the [v1.9.60 benchmarks](docs/benchmarks/neb-1.9.60-fleet.md). [AMD measurements and test conditions](docs/benchmarks/neb-1.9.59-amd.md) · [CSV](docs/benchmarks/neb-1.9.59-amd.csv)

### Previous NVIDIA benchmarks · v1.9.58

These are the last measured Linux rates for the listed NVIDIA cards. The gain columns compare v1.9.58 with v1.9.57 on the same GPU and model.

| GPU | Power allowance | Heights, Kepler / TESS | Kepler MH/s | Gain | TESS MH/s | Gain |
|---|---:|---|---:|---:|---:|---:|
| RTX 5090 | 600 W | 7812 / 7653 | 573.08 | +17.3% | 5,722.21 | +0.03% |
| RTX 5080 | 400 W | 7650 / 7651 | 416.36 | +28.5% | 2,687.78 | +3.5% |
| RTX 5070 Ti | 350 W | 7652 / 7653 | 166.70 | +46.3% | 1,953.44 | +3.5% |
| RTX 3070 A | 250 W | 7652 / 7653 | 49.29 | +19.0% | 699.40 | +3.7% |
| RTX 3070 B | 250 W | 7652 / 7653 | 49.41 | +18.0% | 710.98 | +1.9% |
| RTX 3070 C | 240 W | 7652 / 7653 | 49.81 | +21.0% | 713.31 | — |
| CMP 170HX, shared | 300 W | 7652 / 7653 | 57.42 | — | 806.20 | — |

The CMP 170HX shared its GPU with a verifier. See the full fleet results for other model heights and measurement windows. [v1.9.58 fleet benchmarks](docs/benchmarks/neb-1.9.58-fleet.md) · [CSV](docs/benchmarks/neb-1.9.58-fleet.csv)

**0% NEB miner fee.** Suprnova PPLNS pool fee is 1%. Linux, Windows, HiveOS, mmpOS, SMOS and Docker packages support NVIDIA CUDA and AMD OpenCL. [Download v1.9.59](https://github.com/ocminer/suprminer/releases/tag/v1.9.59) · [Setup](docs/NEB_RELEASE_GUIDE.md) · [Pool](https://neb.suprnova.cc/) · [Discord](https://discord.gg/29RHZwvVPN)

## Suprminer 1.9.58 — faster NEB mining

Kepler is faster on the tested RTX cards. This release also fixes a large slowdown on certain trained TESS models and improves continuity when the pool updates a job.

| GPU | Power allowance | Mainnet model | v1.9.57 MH/s | v1.9.58 MH/s | Change |
|---|---:|---|---:|---:|---:|
| RTX 5090 | 600 W | Kepler 7812 | 488.59 | **573.08** | +17.3% |
| RTX 5080 | 400 W | Kepler 7650 | 324.03 | **416.36** | +28.5% |
| RTX 5070 Ti | 350 W | Kepler 7652 | 113.97 | **166.70** | +46.3% |
| RTX 3070 A | 250 W | Kepler 7652 | 41.41 | **49.29** | +19.0% |
| RTX 3070 B | 250 W | Kepler 7652 | 41.88 | **49.41** | +18.0% |

Each card ran both versions on two matched header sequences in reverse order on Linux. The RTX 5090 also delivered **16.7% more on-time shares** across its two matched runs. The [full benchmark table](docs/benchmarks/neb-1.9.58-fleet.md) includes TESS, the shared CMP 170HX and the test conditions. [CSV](docs/benchmarks/neb-1.9.58-fleet.csv)

**0% NEB miner fee · 1% Suprnova PPLNS pool fee.** NEB supports NVIDIA CUDA and AMD OpenCL on Linux, Windows, HiveOS, mmpOS, SMOS and Docker. [Download v1.9.58](https://github.com/ocminer/suprminer/releases/tag/v1.9.58) · [Pool](https://neb.suprnova.cc/) · [Discord](https://discord.gg/29RHZwvVPN)

## Suprminer 1.9.57 — Pearl FP8 and faster NEB mining

Suprminer 1.9.57 prepares PRL miners for Pearl's FP8 upgrade. `-a prl` (or `pearl`) now follows the pool: it mines today's PRL scheme and switches by itself to the FP8 scheme with the pool's first FP8 job, so one command line works before and after the upgrade. `-a prlold` mines only the scheme before the upgrade.

The FP8 scheme runs on RTX 50 series and RTX PRO Blackwell cards. Rates on Pearl's FP8 test network, Linux, each card at its stock power allowance:

| GPU | Power allowance | PRL FP8 |
| --- | ---: | ---: |
| RTX 5090 | 600 W | 344-371 TH/s |
| RTX 5090 | 420 W | 266 TH/s |
| RTX 5080 | 400 W | 199-206 TH/s |
| RTX 5070 Ti | 350 W | 173 TH/s |

TH/s is 10^12 FP8 products per second. The cards run at their power limit in this workload, so cooling changes the rate by several percent. Every share is checked with Pearl's own verifier before it is sent, and the miner needs about a quarter of a CPU core per card. A card that reaches 90 °C rests while the others keep mining (`PEARL_FP8_MAX_TEMP`). The Windows build has not been run on a physical GPU. [Download 1.9.57](https://github.com/ocminer/suprminer/releases/tag/v1.9.57)

### NEB mainnet performance

Faster dense Kepler mining on selected NVIDIA cards. Suprminer also retries when GPU memory pressure temporarily prevents it from preparing a model. **0% NEB miner fee.**

| GPU | Power allowance | v1.9.56 | v1.9.57 | Gain |
| --- | ---: | ---: | ---: | ---: |
| RTX 5090 | 600 W | 229.48 MH/s | **306.69 MH/s** | +33.6% |
| RTX 5080 | 400 W | 135.85 MH/s | **193.37 MH/s** | +42.3% |
| RTX 3070 | 250 W | 29.50 MH/s | **42.01 MH/s** | +42.4% |

Each row compares the same GPU on the same trained mainnet Kepler model at height 7652, replayed on Linux. Rates are warm measurements and vary with model weights. [Measurement details](docs/benchmarks/neb-1.9.57-fleet.md) · [NEB pool](https://neb.suprnova.cc/)

## Suprminer 1.9.56 — faster NEB on RTX 3070 and RTX 5090

Suprminer 1.9.56 improves NEB mining on desktop RTX 3070 and RTX 5090 cards. The NVIDIA startup display shows available clock and fan readings. A ten-second rate sample that includes both slots now reads `rate window Kepler + TESS`. On shutdown, completed shares have time to reach the pool. **0% NEB miner fee.**

### NEB benchmarks by GPU

Each cell gives **Kepler / TESS** in MH/s on the same captured model pair. A and B are two different mainnet snapshots. Power is the board allowance, and the runs used automatic clocks. Linux package rows compare the published binaries. Two additional RTX 5090 rows show earlier measurements with a prerelease build.

| GPU | Power allowance | Model pair | 1.9.55 MH/s | 1.9.56 MH/s | Change K / T | Measurement |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| RTX 5090 | 600 W | A | 395.08 / 5207.38 | **414.54 / 5585.91** | +4.9% / +7.3% | Linux package |
| RTX 5080 | 400 W | A | 230.63 / 2231.57 | **230.76 / 2234.79** | +0.1% / +0.1% | Linux package |
| RTX 5070 Ti | 350 W | A | 191.27 / 1837.52 | **191.93 / 1845.47** | +0.3% / +0.4% | Linux package |
| RTX 4070 Ti SUPER | 285 W | A | 151.92 / 1675.04 | **162.98 / 1674.07** | +7.3% / — | Linux package, shared |
| Radeon RX 7900 XTX | 350 W | A | 50.93 / 688.14 | **50.51 / 945.39** | — / +37.4% | Linux OpenCL |
| RTX 3070 A | 250 W | A | 55.58 / 686.06 | **66.09 / 701.49** | +18.9% / +2.3% | Linux package, dual-GPU |
| RTX 3070 A | 250 W | B | 126.06 / 905.98 | **137.97 / 913.81** | +9.5% / +0.9% | Linux package, dual-GPU |
| RTX 3070 B | 250 W | A | 55.99 / 699.05 | **67.12 / 713.70** | +19.9% / +2.1% | Linux package, dual-GPU |
| RTX 3070 B | 250 W | B | 128.68 / 922.02 | **140.46 / 929.61** | +9.2% / +0.8% | Linux package, dual-GPU |
| RTX 5090 | 600 W | A | 387.71 / 5099.50 | **405.65 / 5468.66** | +4.6% / +7.2% | Prerelease build |
| RTX 5090 | 600 W | B | 627.23 / 6703.60 | **730.22 / 7084.72** | +16.4% / +5.7% | Prerelease build |

Across 192 seconds including startup and four model visits, the two RTX 3070s each gained **12.4%**, from 376.80 to 423.63 MH/s and from 383.50 to 431.16 MH/s. Single-run differences under 1% are within normal variation.

### Last measured on earlier releases

These cards were measured on earlier trained models. Each row gives the release actually tested. As the network trains its models, the rate on the same card can change substantially.

| GPU | Power allowance | Tested version | Kepler MH/s | TESS MH/s | Test conditions |
| --- | ---: | ---: | ---: | ---: | --- |
| RTX PRO 6000 Blackwell 96 GB #1 | 600 W | 1.9.55 | 471.08 | 7077.5 | Qualification benchmark |
| RTX PRO 6000 Blackwell 96 GB #2 | 600 W | 1.9.55 | 470.21 | 7054 | Qualification benchmark |
| H100 80 GB | 700 W | 1.9.55 | 291.72 | 4280.38 | Qualification benchmark |
| Tesla V100 16 GB | 300 W | 1.9.55 | 112.43 | 988.51 | Linux qualification benchmark |
| CMP 170HX | 250 W | 1.9.55 | 94.17 | 814.76 | Shared with verifier |
| A100 SXM4 80 GB | 400 W | 1.9.51 | 305 | 2100 | Release executable |
| Radeon RX 7600 XT | 165 W | 1.9.51 | 78.5 | 269 | OpenCL |
| Radeon Instinct MI50 | 225 W | 1.9.51 | — | 284 | OpenCL, TESS only |
| Radeon Instinct MI50 | 225 W | 1.9.49 | 19.9 | 287 | OpenCL, short thermal-limited run |

The fleet has measurements for the **RTX 4070 Ti SUPER** and **RTX 5070 Ti**. The base RTX 4070 and RTX 5070 have no verified measurement here.

[Benchmark methods and model hashes](docs/benchmarks/neb-1.9.56-fleet.md) · [All cards (CSV)](docs/benchmarks/neb-1.9.56-card-coverage.csv) · [Linux package comparisons (CSV)](docs/benchmarks/neb-1.9.56-packaged.csv)

NVIDIA CUDA and AMD OpenCL for NEB. Packages for Linux, Windows, HiveOS, mmpOS and SMOS, plus NVIDIA and AMD Docker images. Tesla V100 support is available on Linux. [Download 1.9.56](https://github.com/ocminer/suprminer/releases/tag/v1.9.56) · [NEB setup](docs/NEB_RELEASE_GUIDE.md) · [Pool](https://neb.suprnova.cc/)

### Previous release: 1.9.55 — NEB performance and stability update

**0% miner fee. NVIDIA and AMD.** Faster NEB mining on selected cards,
smoother model changes, and improved stability when pool work changes.
TESS predictions are enabled by default on supporting pools.

Matched Linux benchmarks: **Kepler / TESS, MH/s**, identical trained models and unchanged clocks.

| GPU | Power allowance | 1.9.54 | 1.9.55 | Update benefit |
|---|---:|---:|---:|---|
| RTX PRO 6000 Blackwell (96 GB) | 600 W | 471.79 / 6880.12 | **471.08 / 7077.50** (+ predictions†) | **+2.87% TESS** |
| RTX 5090 | 600 W | 436.59 / 5627.13 | **438.09 / 5683.25** (+ predictions†) | Retained steady speed; improved model switching |
| H100 (80 GB) | 700 W | 288.87 / 4280.38 | **291.72 / 4280.38** (+ predictions†) | **+0.99% Kepler** |
| RTX 5080 | 400 W | 253.14 / 2431.62 | **253.31 / 2434.25** (+ predictions†) | Retained steady speed; prediction support |
| RTX 4070 Ti SUPER² | 285 W | 174.50 / 1798.00 | **174.78 / 1796.75** (+ predictions†) | Retained steady speed; prediction support |
| CMP 170HX² | 250 W | — | **94.17 / 814.76** (+ predictions†) | Prediction support; shared measurement |
| RTX 3070 | 250 W | 82.41 / 726.12 | **83.42 / 734.81** (+ predictions†) | **+1.22% Kepler / +1.20% TESS** |
| Tesla V100 (16 GB) | 300 W | 108.71 / 948.16 | **112.43 / 988.51** (+ predictions†) | **+3.43% Kepler / +4.26% TESS** |

† **Optional, variable prediction potential**, not included in the displayed steady rates. The benefit depends on GPU, models and pool timing; it is not a guaranteed gain on every card. Paired live tests measured **+0.75% combined throughput on RTX 3070** and **+1.58% on RTX PRO 6000** with predictions enabled. These are separate tests, not percentages to add to the static gains.
² The 4070 Ti SUPER and CMP measurements shared their GPUs with another service. RTX 5090 warm-repeat rates are shown; its steady-rate difference varied with boost. Rates change with network models. [Full test conditions](docs/benchmarks/neb-1.9.55-fleet.md).

Prediction controls: `--disable-neb-predictions`,
`--disable-neb-tess-predictions`, `--disable-neb-kepler-predictions`.
CPU share checks and verified TLS remain enabled.

Linux, Windows, HiveOS, mmpOS, SMOS and NVIDIA/AMD Docker builds.
V100 NEB support is Linux-only.

[Download 1.9.55](https://github.com/ocminer/suprminer/releases/tag/v1.9.55) ·
[NEB setup](docs/NEB_RELEASE_GUIDE.md) · [NEB pool](https://neb.suprnova.cc/)

### Suprminer 1.9.54 — Tesla V100 and Turing support

**NEB 1.0.1 mainnet.** Use `-a neb`. **0% miner fee.**

- **Tesla V100** gained Linux NEB support. Its 16 GB model measured 942 MH/s on TESS and 131 MH/s on Kepler at 300 W.
- The release also supports RTX 20, GTX 16 and CMP 30HX, 40HX and 50HX. Physical Turing hashrates were unmeasured.

<!-- NEB1954:BEGIN -->
| GPU | Power allowance | Kepler | TESS | Before |
|---|---:|---:|---:|---|
| Tesla V100 (16 GB) | 300 W | 131 MH/s | 942 MH/s | not supported |

Models of 22 November 2026, Linux, unchanged clocks, every share checked against
the CPU reference, none rejected. Rates depend on the model of each block.
<!-- NEB1954:END -->

[Download 1.9.54](https://github.com/ocminer/suprminer/releases/tag/v1.9.54) ·
[NEB setup](docs/NEB_RELEASE_GUIDE.md) · [NEB pool](https://neb.suprnova.cc/)

### Previous release: 1.9.53 — faster NEB on dense Kepler models, one download per platform

**NEB 1.0.1 mainnet.** Use `-a neb`. **0% miner fee.**

- On the denser Kepler model of 21 November, the measured RTX 40 and 50 series, RTX PRO 6000, H100 and CMP 170HX ran 10–13% faster. The measurements below cover the individual cards.
- **One download per platform.** Linux, Windows, HiveOS (Ubuntu 20.04 and 22.04
  base), mmpOS and SMOS each have a single archive that holds the NVIDIA build
  and the AMD (OpenCL) build `suprminer-neptune-amd`. HiveOS and mmpOS start the
  AMD build on rigs without an NVIDIA card; `--amd` or `--nvidia` in the extra
  arguments forces one. On Windows use `start-neb.bat` (NVIDIA) or
  `start-neb-amd.bat` (AMD). Docker keeps the `-amd` tag. `SHA256SUMS` lists all
  checksums.

<!-- NEB1953:BEGIN -->
Kepler model of 21 November 2026 (evening, dense), same work for both versions:

| GPU | Power allowance | 1.9.52 | 1.9.53 | Gain |
|---|---:|---:|---:|---:|
| RTX PRO 6000 (96 GB) | 600 W | 390 MH/s | **429 MH/s** | +10% |
| RTX 5090 | 600 W | 368 MH/s | **405 MH/s** | +10% |
| H100 (80 GB) | firmware maximum | 217 MH/s | **241 MH/s** | +11% |
| RTX 5080 | 400 W | 206 MH/s | **231 MH/s** | +12% |
| RTX 4070 Ti SUPER | 285 W | 139.5 MH/s | **154.5 MH/s** | +11% |
| CMP 170HX (memory-unlocked) | 250 W | 80.5 MH/s | **91 MH/s** | +13% |
| RTX 3070 | 250 W | 59 MH/s | 59 MH/s | unchanged |

Linux, unchanged clocks, every share checked against the CPU reference, none
rejected. Rates on this model are lower than the earlier tables for every card
because the model changed; rates of different days cannot be compared.
<!-- NEB1953:END -->

- AMD (OpenCL) and all other algorithms are unchanged from 1.9.52.
- Physical Windows GPU execution and unlisted AMD generations remain unqualified.

[Download 1.9.53](https://github.com/ocminer/suprminer/releases/tag/v1.9.53) ·
[NEB setup](docs/NEB_RELEASE_GUIDE.md) · [NEB pool](https://neb.suprnova.cc/)

### Suprminer 1.9.52 — miner statistics API and faster TESS startup

**NEB 1.0.1 mainnet.** Use `-a neb`. **0% miner fee.**

- **`-b [ADDR:]PORT`** (also `--api-bind`) enables the miner statistics API.
  `-b 4068` listens on this computer only, `-b 0.0.0.0:4068` on all interfaces,
  `-b 0` turns it off. The port answers the text commands `summary`,
  `threads` and `pool` (`echo -n summary | nc 127.0.0.1 4068`) and, as before,
  HTTP JSON for HiveOS, mmpOS and SMOS.
- The RTX 5090 reached 4.60 GH/s on TESS after startup, up from 4.33 GH/s in v1.9.51.
- **NEB:** after a GPU error that leaves a card unusable for the running
  process (illegal memory access, launch failure) the miner now starts itself
  again with the same arguments instead of retrying forever with idle cards.
- **A100 80 GB** measured: Kepler 305 MH/s, TESS 2.10 GH/s.

<!-- NEB1952:BEGIN -->
All cards on the Kepler and TESS models of 21 November 2026 (Kepler / TESS):

| GPU | Power allowance | Kepler | TESS |
|---|---:|---:|---:|
| RTX PRO 6000 (96 GB) | 600 W | 917 MH/s | 5.90 GH/s |
| RTX 5090 | 600 W | 804 MH/s | 4.60 GH/s |
| H100 (80 GB) | firmware maximum | 533 MH/s | 3.68 GH/s |
| A100 (80 GB) | 400 W | 305 MH/s | 2.10 GH/s |
| RTX 5080 | 400 W | 428 MH/s | 1.91 GH/s |
| RTX 4070 Ti SUPER | 285 W | 325 MH/s | 1.42 GH/s |
| CMP 170HX (memory-unlocked) | 250 W | 183 MH/s | 1.29 GH/s |
| RTX 3070 | 250 W | 157 MH/s | 576 MH/s |
| RX 7900 XTX (OpenCL) | 350 W | 241 MH/s | 760 MH/s |
| RX 7600 XT (OpenCL) | 165 W | 78.5 MH/s | 269 MH/s |
| Radeon Instinct MI50 (OpenCL) | 225 W | not measured | 284 MH/s |

Linux, 90 seconds per model at the existing clocks. All submitted shares passed verification. The RTX 5090 was remeasured with v1.9.52. The other figures came from v1.9.51, using the release executable on the A100 and development builds on the PRO 6000, H100 and CMP 170HX. Rates vary by block.
<!-- NEB1952:END -->

Linux, Windows, HiveOS, mmpOS, SMOS and Docker have separate NVIDIA and AMD packages.
Physical Windows GPU execution and unlisted AMD generations remain unqualified.

[Download 1.9.52](https://github.com/ocminer/suprminer/releases/tag/v1.9.52) ·
[NEB setup](docs/NEB_RELEASE_GUIDE.md) · [NEB pool](https://neb.suprnova.cc/)

### Suprminer 1.9.51 — faster NEB on H100 and CMP 170HX


**NEB 1.0.1 mainnet.** Use `-a neb`. **0% miner fee.**

The H100 and CMP 170HX gained speed on both models. The RTX PRO 6000 also improved on Kepler.

<!-- NEB1951:BEGIN -->
| GPU | Power allowance | 1.9.50 Kepler / TESS | 1.9.51 Kepler / TESS | Gain Kepler / TESS |
|---|---:|---:|---:|---:|
| H100 (80 GB) | firmware maximum (about 590 W drawn) | 92 MH/s / 76 MH/s | **533 MH/s / 3.68 GH/s** | **5.8x / 48x** |
| CMP 170HX (memory-unlocked, 48 GB free) | 250 W | 62 MH/s / 70 MH/s | **183 MH/s / 1.29 GH/s** | **2.9x / 18x** |
| RTX PRO 6000 (96 GB) | 600 W | 813 MH/s / 5.86 GH/s | **917 MH/s / 5.90 GH/s** | **+12.8% / +0.7%** |
| RTX 5090 (32 GB) | 600 W | 797 MH/s / 4.53 GH/s | 795 MH/s / 4.51 GH/s | within run variation |

Measured on Linux on 21 November 2026 with the Kepler and TESS models the main
network had that day, the same work for both versions (90 s per model),
unchanged clocks, one run per version and card. H100, PRO 6000 and CMP 170HX
rates of 1.9.51 are from the development build. The
RTX 5090 pair was run back to back. The CMP 170HX shared its card with another
program that held 16 GB and ran at 84-85 C, so its Kepler rate fell from 190
to 181 MH/s during the run. Every returned share passed an independent CPU
reference; none was rejected. Rates are for two fixed models and depend on the
model of each block; the reported hashrate counts only evaluated attempts.
<!-- NEB1951:END -->

All cards measured with 1.9.51 on the models of 21 November 2026 (Kepler / TESS):

| GPU | Power allowance | Kepler | TESS |
|---|---:|---:|---:|
| RTX PRO 6000 (96 GB) | 600 W | 917 MH/s | 5.90 GH/s |
| RTX 5090 | 600 W | 804 MH/s | 4.58 GH/s |
| H100 (80 GB) | firmware maximum | 533 MH/s | 3.68 GH/s |
| RTX 5080 | 400 W | 428 MH/s | 1.91 GH/s |
| RTX 4070 Ti SUPER | 285 W | 325 MH/s | 1.42 GH/s |
| CMP 170HX (memory-unlocked) | 250 W | 183 MH/s | 1.29 GH/s |
| RTX 3070 | 250 W | 157 MH/s | 576 MH/s |
| RX 7900 XTX (OpenCL) | 350 W | 241 MH/s | 760 MH/s |
| RX 7600 XT (OpenCL) | 165 W | 78.5 MH/s | 269 MH/s |
| Radeon Instinct MI50 (OpenCL) | 225 W | not measured | 284 MH/s |

RTX 5090, 5080, 4070 Ti SUPER, 3070 and the AMD cards ran the final release
executables. PRO 6000, H100 and CMP 170HX ran the development build. Same work for every card (90 s per model, TESS rate after both models
were loaded), every share checked against the CPU reference, none rejected.
The MI50 reached its 100 C limit after one minute at 225 W in our open test
bench and was stopped before its Kepler phase. The tables of the earlier
releases further down were measured on the models of earlier days; rates of
different days cannot be compared (the same RTX 5090 gave 362 MH/s on the
Kepler model of 20 November and 804 MH/s on that of 21 November).

On a single, long Kepler run the RTX 5090 reached 864 MH/s with a nondefault setting. Alternating Kepler and TESS blocks were faster at the default settings.

Linux, Windows, HiveOS, mmpOS, SMOS and Docker have separate NVIDIA and AMD packages.
AMD names retain `quantus-opencl` / `_opencl`; they include NEB as well.
The `quantus-vulkan` Linux package uses OpenCL for NEB. Physical Windows GPU
execution and unlisted AMD generations remain unqualified.

[Download 1.9.51](https://github.com/ocminer/suprminer/releases/tag/v1.9.51) ·
[NEB setup](docs/NEB_RELEASE_GUIDE.md) · [NEB pool](https://neb.suprnova.cc/)

Windows archives include **`start-neb.bat`**: enter your NEB wallet address and
start mining at `neb.suprnova.cc:7804`. No miner fee; the pool charges 1%.

### Suprminer 1.9.50 — faster TESS on RTX 30, 40 and 50 series

The tested cards gained 5.0–8.9% on TESS. The table gives the matched Kepler results as well.

<!-- NEB1950:BEGIN -->
| GPU | Power allowance | 1.9.49 Kepler / TESS | 1.9.50 Kepler / TESS | Gain Kepler / TESS |
|---|---:|---:|---:|---:|
| RTX 5090 | 600 W | 361 MH/s / 5.11 GH/s | **362 MH/s / 5.37 GH/s** | **0% / +5.0%** |
| RTX 5080 | 400 W | 206 MH/s / 2.14 GH/s | **211 MH/s / 2.34 GH/s** | **+2.3% / +8.9%** |
| RTX 3070 | 250 W | 69.9 MH/s / 669 MH/s | **69.9 MH/s / 712 MH/s** | **0% / +6.4%** |

Measured on Linux on 20 and 21 November 2026 with the Kepler and TESS models
the main network had on 20 November 2026, the same work for both versions (90 s
per model), unchanged clocks, maximum firmware power. RTX 5090: mean of an
A/B/B/A sequence on a warm card; RTX 5080 (two cards) and RTX 3070 (two cards):
one run per version. Every returned share passed an independent CPU reference;
none was rejected. Rates are for two fixed models and depend on the model of
each block; the reported hashrate counts only evaluated attempts.
<!-- NEB1950:END -->

- HiveOS: the miner log is now written to the file HiveOS reads (`miner log`).
- AMD (OpenCL) and all other algorithms are unchanged from 1.9.49.

### Suprminer 1.9.49 — faster NEB on AMD

The RX 7900 XTX, RX 7600 XT and Radeon Instinct MI50 gained speed on both Kepler and TESS.

<!-- NEB1949_AMD:BEGIN -->
| GPU (OpenCL) | Power allowance | 1.9.48 Kepler / TESS | 1.9.49 Kepler / TESS | Gain Kepler / TESS |
|---|---:|---:|---:|---:|
| RX 7900 XTX | 350 W | 21.0 / 21.3 MH/s | **97.6 / 874 MH/s** | **4.6x / 41x** |
| RX 7600 XT | 165 W | 6.1 / 6.5 MH/s | **29.8 / 311 MH/s** | **4.9x / 48x** |
| Radeon Instinct MI50 | 225 W | 5.1 / 5.6 MH/s | **19.9 / 287 MH/s** | **3.9x / 51x** |

Measured on Linux on 20 November 2026 with the Kepler and TESS models the main
network had on 19 November 2026, the same work for both versions (90 s per
model), unchanged clocks. Every returned share passed an independent CPU
reference; none was rejected. These short runs reached the cards' temperature
limits (100 °C junction and more on these air-cooled test cards); sustained
rates depend on cooling.
<!-- NEB1949_AMD:END -->

NVIDIA performance on a fixed model was comparable to v1.9.48.

### Suprminer 1.9.48 — faster NEB on NVIDIA

RTX 30, 40 and 50 series cards gained speed on the tested Kepler and TESS models. Rates count evaluated attempts and depend on the model at each block. Use a standard Stratum pool that allows a variable extranonce.

NEB supports **`stratum+tcp://`** and **`stratum+ssl://`** (certificate and
hostname verified). Suprnova offers TLS on
ports 7806 (PPLNS) and 7807 (solo) in Europe and Asia; see the setup guide.

<!-- NEB1948_BENCHMARKS:BEGIN -->
### NEB 1.9.47 → 1.9.48 on the same trained models

Measured on Linux on 20 November 2026 with the Kepler and TESS models the main
network had on 19 November 2026, the same dataset and the same work cadence for
both versions (90 s per model). Every card ran at its maximum firmware power
allowance with unchanged clocks. Rates are evaluated attempts per second
(Kepler / TESS).

| GPU | Maximum power allowance | 1.9.47 Kepler / TESS | 1.9.48 Kepler / TESS | Gain Kepler / TESS |
|---|---:|---:|---:|---:|
| RTX 5090 | 600 W | 237.1 / 279.0 MH/s | **361.6 MH/s / 4.88 GH/s** | **+53% / 17.5x** |
| RTX 5080 | 400 W | 141.9 / 161.0 MH/s | **204.1 MH/s / 2.01 GH/s** | **+44% / 12.5x** |
| RTX 4070 Ti SUPER | 285 W | 84.2 / 96.4 MH/s | **149.3 MH/s / 1.55 GH/s** | **+77% / 16.1x** |
| RTX 3070 | 250 W | 36.0 / 44.3 MH/s | **63.4 MH/s / 626.9 MH/s** | **+76% / 14.1x** |

Every returned share (7,298 in these runs) passed an independent CPU reference;
none was rejected. The share counts confirm the displayed rates; the
[complete CSV](docs/benchmarks/neb-1948-selection.csv) lists both, with actual
watts, clocks and temperatures, including the second RTX 5080 and RTX 3070. These tests used development builds. The RTX 5070 Ti was supported and had no dedicated benchmark for this release.

These are gross rates for the two recorded models. Hashrate varies with the block. Power limits are board settings and actual consumption is reported separately.
<!-- NEB1948_BENCHMARKS:END -->

### Previous release: 1.9.47

<!-- NEB1947_BENCHMARKS:BEGIN -->
### NEB trained models: 1.9.46 → 1.9.47

Measured on Linux on 19 November 2026 using the same frozen trained Kepler and
TESS models, dataset and work cadence. Every card used its maximum firmware
power allowance; clock settings were unchanged. These trained-model rates are
separate from the historical genesis-model measurements below.

| GPU | Maximum power allowance | 1.9.46 Kepler / TESS | 1.9.47 Kepler / TESS | Gain Kepler / TESS |
|---|---:|---:|---:|---:|
| RTX 5090 | 600 W | 178.68 / 126.54 MH/s | **218.99 / 241.04 MH/s** | **+22.56% / +90.49%** |
| RTX 5080 | 400 W | 111.53 / 85.33 MH/s | **136.85 / 145.93 MH/s** | **+22.71% / +71.02%** |
| RTX 4070 Ti SUPER | 285 W | 57.91 / 48.97 MH/s | **79.74 / 87.26 MH/s** | **+37.70% / +78.19%** |
| RTX 3070 | 250 W | 16.18 / 12.24 MH/s | **28.75 / 39.41 MH/s** | **+77.71% / +222.08%** |

Another RTX 3070 independently measured **28.55 / 38.68 MH/s**
(Kepler / TESS) at its 250 W maximum allowance. The before/after row compares the same physical card.

Each before/after figure averages two arm medians, with baseline runs bracketing
the candidate runs. Stable per-interval windows are 45–85 seconds after the
first job for TESS and 120–175 seconds after the same job for Kepler. Every returned
share passed independent verification. The frame of reference is the development build on these two fixed models.

The [complete CSV](docs/benchmarks/neb-1947-trained-abba.csv) records actual
watts, clocks, temperatures and miner CPU usage. Power allowance is not actual
consumption. The miner does not change clocks or power settings.
<!-- NEB1947_BENCHMARKS:END -->

<!-- NEB1946_BENCHMARKS:BEGIN -->
### Historical genesis-model comparison — 1.9.45 to 1.9.46

Measured on Linux on 18 November 2026 with the actual Kepler and TESS genesis
models, the same dataset and work cadence, and each card's maximum supported
power setting. Clock settings were unchanged. These measurements used qualified development builds.

| GPU | Maximum power setting | 1.9.45 Kepler / TESS | 1.9.46 Kepler / TESS | Gain Kepler / TESS |
|---|---:|---:|---:|---:|
| RTX 5090 | 600 W | 169.69 / 170.43 MH/s | **175.85 / 175.78 MH/s** | **+3.63% / +3.14%** |
| RTX 5080 | 400 W | 100.99 / 101.35 MH/s | **112.72 / 113.12 MH/s** | **+11.61% / +11.61%** |
| RTX PRO 6000 Blackwell Server Edition | 600 W | 188.33 / 189.08 MH/s | **206.26 / 206.98 MH/s** | **+9.52% / +9.47%** |
| A100 SXM4 80GB | 400 W | 50.45 / 51.20 MH/s | **55.59 / 56.90 MH/s** | **+10.19% / +11.13%** |
| H100 80GB HBM3 | 700 W | 96.41 / 96.65 MH/s | **107.75 / 107.65 MH/s** | **+11.76% / +11.37%** |

Four arms per card (1.9.45 / candidate / candidate / 1.9.45). Each result averages
two arm medians, with six 10-second intervals per model after warmup. Every found
share passed the independent upstream CPU reference. These are gross mining rates,
not pool payout measurements; rates change as network models train.

Power settings are not actual consumption. The [complete CSV](docs/benchmarks/neb-1946-mainnet101-abba.csv)
includes sampled watts, core/memory clocks, CPU usage and exact comparison figures.
Each cloud row measures one card; the RTX PRO row is not a multi-card total.
The tested datacenter driver was 580.178.04.

<!-- NEB1946_BENCHMARKS:END -->

### AMD and NVIDIA reference measurements — v1.9.45

Actual NEB 1.0.1 genesis models and dataset, measured on Linux on 18 November
2026 using the final release executables. Each dataset has a fixed
60-second measurement window after warmup. These are initial AMD results and
an NVIDIA regression check, not release-over-release gains.

| GPU | Limit W | Kepler MH/s | TESS MH/s | Mean W | CPU, % of one core |
|---|---:|---:|---:|---:|---:|
| RX 7600 XT | 165 | **6.97** | **6.99** | 160.9 | 5.72 |
| MI50 | 150 | **4.92** | **4.99** | 147.3 | 5.47 |
| RX 7900 XTX | 272 | **18.53** | **19.62** | 274.7 | 9.04 |
| RTX 5090 | 450 | **137.96** | **139.24** | 449.9 | 1.73 |

Limits are configured settings; mean watts are sampled consumption. Clocks
were unchanged. The MI50 and RX 7900 XTX tests used cooler limits of 150 W
and 272 W. CPU use is the miner process after startup, expressed as a percentage
of one CPU core; it includes CPU share validation and depends on share difficulty.
Rates depend on the model, driver and cooling.

[Measured clocks, watts and method (CSV)](docs/benchmarks/neb-1945-mainnet101.csv).
All synthetic benchmark shares passed the independent upstream CPU reference.
The earlier development measurements, including the short 225 W MI50 result,
remain in [AMD qualification details](docs/NEB_OPENCL.md).

Final AMD executables produced **60 accepted shares, zero rejects and zero CPU-invalid shares** on an isolated NEB 1.0.1 chain. All three cards covered both datasets; 60 exact block IDs were independently reconstructed and appeared as parents in later node work. The final NVIDIA executable added 8 accepted shares with zero rejects. This verifies the consensus path, not pool payouts or accounting.

Known Quantus limitation: the OpenCL target-boundary self-test fails on the tested RX 7600 XT and MI50 with AMD OpenCL 3649.0. The same failure was reproduced with the published v1.9.44 binary, and the same driver combination was affected. Quantus on these card/driver combinations is not qualified by this release. This does not affect the NEB checks, which passed independently on both cards; RX 7900 XTX passed the Quantus check. The new AMD Docker image also fails this Quantus self-test on RX 7900 XTX with its bundled ROCm 6.4.3 runtime, including when the published v1.9.44 executable is used. Use the AMD Docker image for NEB; Quantus GPU operation in that image is not qualified.

### Fleet KEP1 reference measurements

These results reuse the **1.9.43 Linux executable, NEB 1.0.0 Kepler genesis
model and dataset**, measured on 17 November 2026. These are historical Kepler figures from that model. Rates vary by model and GPU settings.

| GPU | Limit W | KEP1 reference MH/s | Mean W | Mean core MHz | Memory MHz |
|---|---:|---:|---:|---:|---:|
| RTX 5090 | 450 | **139.31** | 449.9 | 1764 | 13801 |
| RTX 5090 | 600 | **170.74** | 599.9 | 2193 | 13801 |
| RTX 4070 Ti SUPER | 285 | **58.24** | 284.4 | 2640 | 10251 |
| RTX 5080 | 360 | **99.12** | 359.7 | 2604 | 14801 |
| RTX 3070 | 240 | **16.43** | 238.2 | 1871 | 6801 |
| RTX 3070 | 240 | **16.43** | 238.6 | 1896 | 6801 |
| RTX 5080 | 360 | **98.02** | 360.0 | 2574 | 14801 |
| RTX 5070 Ti | 300 | **81.53** | 299.9 | 2578 | 13801 |
| RTX 5090 | 420 | **130.92** | 419.7 | 1660 | 13801 |
| RTX 3070 | 220 | **16.39** | 219.2 | 1846 | 6801 |
| CMP 170HX | 300 | **31.68** | 212.6 | 1295 | 1728 |

Fixed measurement windows follow warmup; each card's shares were checked with
the upstream CPU reference, with zero invalid shares. Clocks were unchanged.
Power limits are settings, not measured consumption; actual mean watts and
clocks are in the [CSV](docs/benchmarks/neb-1944-fleet-kep1-reference.csv).
The RTX 4070 Ti SUPER retained another application's GPU context. Repeated
5080 and 3070 rows represent separate physical cards. The CMP completed the
full measurement at a 300 W limit with native thermal throttling active at
85 C (87 C peak memory); Kepler mean draw was 212.6 W. Its rate reflects
that cooling condition. Original power and verifier service were restored.

The earlier matched RTX 5090 A/B/B/A at 450 W improved KEP1 from
**136.00 to 139.19 MH/s (+2.35%)** in 1.9.43. This optimization is preserved;
The current trained-model gains and historical genesis-model gains are listed above. Historical RET2 figures below
are for the old network and must not be interpreted as TESS performance.


## Historical Suprminer 1.9.43 measurements — NEB 1.0.0

### Mainnet before / after — RTX 5090

| GPU / power limit | Architecture | 1.9.42 | 1.9.43 | Gain |
|---|---|---:|---:|---:|
| RTX 5090 / 450 W | KEP1 | 136.00 MH/s | **139.19 MH/s** | **+2.35%** |
| RTX 5090 / 450 W | RET2 | 60.51 MH/s | **62.08 MH/s** | **+2.60%** |

Measured on Linux, CUDA 13.3, on 17 November 2026 with the mainnet genesis
models and dataset. After 45 seconds of warmup per architecture, four 30-second
A/B/B/A arms were averaged by build. Power limit and clocks were unchanged.
These are performance measurements from the qualified development build
used for 1.9.43; rates depend on the model and GPU settings.
[Individual measurements](docs/benchmarks/neb-mainnet-2026-11-17-5090.csv).

The final Linux 1.9.43 executable measured **138.43 MH/s KEP1 and 61.71 MH/s
RET2** on the same mainnet models, with CPU use of **1.45% of one core**. All
56 submitted test shares matched the upstream CPU reference. This is a controlled synthetic
workload, not a pool earnings measurement.

Both architectures also mined on an isolated chain using the real NEB 1.0.0
mainnet consensus. Physical Windows GPU performance and other cards were not
remeasured for this optimization. The 1.9.42 table below is historical, using
different fixed models; it is not the baseline for this mainnet comparison.

## Suprminer 1.9.42 — historical NEB v0.3.0 measurements


This release improved KEP1 and RET2 hashrates. The following table identifies the GPU, power limit and previous result.

[Download 1.9.42](https://github.com/ocminer/suprminer/releases/tag/v1.9.42) ·
[NEB setup guide](docs/NEB_RELEASE_GUIDE.md)

### NEB v0.3.0 measurements — 1.9.42

| GPU | Power limit | KEP1 | RET2 | 1.9.41 (KEP1 / RET2) |
|---|---:|---:|---:|---:|
| RTX PRO 6000 | 600 W | **193.2 MH/s** | **82.1 MH/s** | 139.0 / 66.6 MH/s |
| RTX 5090 | 575 W | **163.9 MH/s** | **72.2 MH/s** | 120.9 / 56.2 MH/s |
| RTX 5090 | 450 W | **139.4 MH/s** | **61.1 MH/s** | 102.4 / 47.3 MH/s |
| RTX 5080 | 360 W | **99.7 MH/s** | **38.1 MH/s** | 71.8 / 32.4 MH/s |
| RTX 5070 Ti | 300 W | **82.4 MH/s** | **28.1 MH/s** | 59.3 / 25.0 MH/s |
| RTX 3070 | 240 W | **16.5 MH/s** | **7.9 MH/s** | 3.9 / 3.3 MH/s |

Measured on Linux on 2026-11-13 with the built-in `--neb-test` benchmark (fixed
seeded models, 12 to 60 seconds per network; the 450 W row is the final release
executable). Clocks were unchanged; the power
limit is the card's configured limit. Each row is one run. Actual pool rates
alternate between KEP1 and RET2 blocks and vary with the model.

The full benchmark passed on RTX 5090, RTX PRO 6000, RTX 5080, RTX 5070 Ti and RTX 3070, and on the Linux and both HiveOS executables. The Linux pool run recorded zero rejected shares and used 1.4% of one CPU core. Windows GPU hashrate was unmeasured.

## Suprminer 1.9.41 — NEB v0.3.0 (previous release)


The RTX 5090 exceeded one thousand times its v1.9.40 NEB rate on the measured v0.3.0 models.

[Download 1.9.41](https://github.com/ocminer/suprminer/releases/tag/v1.9.41) ·
[NEB setup guide](docs/NEB_RELEASE_GUIDE.md) ·
[Pre-fork 1.9.39](https://github.com/ocminer/suprminer/releases/tag/v1.9.39)

### NEB v0.3.0 measurements — 1.9.41

| GPU | Power limit | KEP1 | RET2 |
|---|---:|---:|---:|
| RTX 5090 | 575 W | **120.9 MH/s** | **56.2 MH/s** |
| RTX 5090 | 450 W | **102.4 MH/s** | **47.3 MH/s** |
| RTX 5080 | 360 W | **71.8 MH/s** | **32.4 MH/s** |
| RTX 5070 Ti | 300 W | **59.3 MH/s** | **25.0 MH/s** |
| RTX 3070 | 240 W | 3.9 MH/s | 3.3 MH/s |

For comparison, 1.9.40 reached 0.075 MH/s (KEP1) and 0.020 MH/s (RET2) on the
RTX 5090 at 450 W.

Measured on Linux with the 1.9.41 CUDA build on 2026-11-13, using the built-in
`--neb-test` benchmark (fixed seeded models, 6 to 60 seconds per network). The
450 W row is the final release executable (60 seconds per network; the HiveOS
20.04 package measured 103.0 / 47.4 MH/s). Clocks were unchanged; the power limit
is the card's configured limit. Each row is one run. Actual pool rates alternate between KEP1 and RET2 blocks and vary with the
model.

The RTX 5090, RTX 5080, RTX 5070 Ti and RTX 3070 passed the full benchmark. The final Linux executable mined four confirmed blocks on a private v0.3.0 chain. A separate post-fork rehearsal pool accepted every submitted share. Steady pool CPU use was 2.0% of one core. Physical Windows GPU hashrate was unmeasured.

## Suprminer 1.9.40 — NEB v0.3.0


**Required for NEB block 8800. This version supports only the new KEP1/RET2
algorithm. Keep 1.9.39 for pre-fork NEB jobs and switch when your pool activates
the fork.** Old NEB jobs are refused; the product remains Suprminer and the
command stays `-a neb`. KEP1 begins at block 8800, RET2 at block 8801.
For Docker NEB deployments before pool activation, pin
`ocminersupr/suprminer-base:1.9.39`; `latest` moves to 1.9.40.

The new 259.9 MB dataset downloads automatically with BLAKE3 verification.
NVIDIA Linux, Windows, HiveOS, mmpOS, SMOS and Docker packages include new NEB.
The Quantus OpenCL/Vulkan packages remain available for their existing algorithms.
The miner verifies every submitted share. The CPU measurements below use one core as the reference.

[Download 1.9.40](https://github.com/ocminer/suprminer/releases/tag/v1.9.40) ·
[NEB setup guide](docs/NEB_RELEASE_GUIDE.md) ·
[Pre-fork 1.9.39](https://github.com/ocminer/suprminer/releases/tag/v1.9.39)

### NEB v0.3.0 measurements — 1.9.40

Measured on Linux using the final 1.9.40 CUDA executables on 2026-11-11,
with a 60-second built-in benchmark and a fixed seeded model for each
architecture. The existing 450 W limit and clocks were unchanged. GPU watts and clocks
are sampled averages during the benchmark; CPU percentages refer to one core.
Each row is one run, not a matched A/B comparison. The Docker image contains the
same executable as the portable Linux bundle. These are initial post-fork
algorithm measurements, not an old/new speedup comparison. Actual pool rates
vary with the model and share difficulty.

| GPU | Build | Network | kH/s | Limit W | GPU W | Core MHz | Memory MHz | CPU % of one core |
|---|---|---|---:|---:|---:|---:|---:|---:|
| RTX 5090 | Portable Linux / Docker | KEP1 | **75.065** | 450 | 347.2 | 2837 | 13801 | 0.74 |
| RTX 5090 | Portable Linux / Docker | RET2 | **19.585** | 450 | 376.0 | 2806 | 13801 | 0.37 |
| RTX 5090 | HiveOS 20.04 | KEP1 | **65.571** | 450 | 355.7 | 2839 | 13801 | 0.55 |
| RTX 5090 | HiveOS 20.04 | RET2 | **22.808** | 450 | 450.2 | 2774 | 13801 | 0.25 |

The final Linux executable was tested on an RTX 5090 against NEB v0.3.0.
Both KEP1 and RET2 produced accepted shares and node-confirmed blocks.
Steady pool-test CPU use was 0.94% of one core. Old NEB
jobs were refused with a clear requirement message and zero reported mining rate.
Quantus, NPT and XNT regression checks passed. Native Windows builds and CPU protocol tests passed. Physical
Windows GPU mining and other GPU models were not tested in this release session.

The HiveOS 20.04 package also passed automatic replacement of the old cached
dataset and live statistics checks with curl 7.58.


New KEP1/RET2 kH/s figures are not comparable to the old NEB algorithm's MH/s figures.

## Suprminer 1.9.39

On the RTX 5070 Ti at 300 W, the benchmark rose from 21.57 to 31.42 MH/s (+45.7%). Live pool hashrate rose from 22.02 to 36.81 MH/s. On the RTX 5090 at 450 W, development tests reached 65.9–66.5 MH/s in the benchmark and 65.4 MH/s in a 27-minute pool run with 65 accepted shares and zero rejects. The earlier pool rate was 40.01 MH/s.

```sh
./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u YOUR_NEB_ADDRESS.rig01 -p x
```

[Download 1.9.39](https://github.com/ocminer/suprminer/releases/tag/v1.9.39) ·
[Release notes](https://github.com/ocminer/suprminer/releases/tag/v1.9.39) ·
[NEB](docs/NEB_RELEASE_GUIDE.md)

## Historical pre-fork NEB performance — 1.9.39

Release executable on Linux, stock clocks. Benchmark rows are the built-in
`--neb-test` benchmark (30 seconds per run, A/B/B/A order). The pool row is the
average of the miner's own rate over live mining on `neb.suprnova.cc:7804`
after the first 30 seconds. Watts and clocks are GPU averages while hashing.

| GPU | Limit W | Version / test | MH/s | GPU W | SM MHz | Pool shares |
|---|---:|---|---:|---:|---:|---|
| RTX 5070 Ti | 300 | 1.9.38 Default (benchmark) | 21.57 | 291.1 | 2744 | |
| RTX 5070 Ti | 300 | 1.9.39 Default (benchmark) | **31.42** | 294.2 | 2749 | |
| RTX 5070 Ti | 300 | 1.9.39 Default (pool, 26 min) | **36.81** | 299.4 | 2743 | 63 accepted, 0 rejected |

## Suprminer 1.9.38

This release fixed low NEB hashrate reporting on Windows and WSL2. On the pool, the RTX 5090 at 450 W reached 40.01 MH/s (+18.6%) and the RTX 5070 Ti at 300 W reached 22.02 MH/s (+16.2%) against v1.9.37.

```sh
./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u YOUR_NEB_ADDRESS.rig01 -p x
```

[Download 1.9.38](https://github.com/ocminer/suprminer/releases/tag/v1.9.38) ·
[Release notes](https://github.com/ocminer/suprminer/releases/tag/v1.9.38) ·
[NEB](docs/NEB_RELEASE_GUIDE.md)

## Historical pre-fork NEB performance — 1.9.38

Measured on Linux with the release executable on 2026-11-10/11, stock clocks,
no overclocking. Benchmark rows are the built-in `--neb-test` benchmark
(30 seconds per run, A/B/B/A order, four runs per setting). Pool rows are
averages of the miner's own rate over live mining on `neb.suprnova.cc:7804`
after the first 30 seconds, with every share checked by the CPU reference.
Watts and clocks are GPU averages while hashing.

| GPU | Limit W | Test | MH/s | GPU W | SM MHz | Pool shares |
|---|---:|---|---:|---:|---:|---|
| RTX 5090 | 450 | Benchmark, setting B | 33.35 | 449.9 | 2193 | |
| RTX 5090 | 450 | Benchmark, setting B | **38.33** | 447.6 | 2014 | |
| RTX 5090 | 450 | Default (pool, 25 min) | **40.01** | 449.5 | 2026 | 57 accepted, 0 rejected |
| RTX 5070 Ti | 300 | Default (pool, 21 min) | **22.02** | 299.2 | 2761 | 61 accepted, 0 rejected |

Other GPUs were unmeasured in this release.

## Suprminer 1.9.37

This release fixed repeated reconnects on Windows and on slow or remote pool connections.

[Download 1.9.37](https://github.com/ocminer/suprminer/releases/tag/v1.9.37) ·
[Release notes](https://github.com/ocminer/suprminer/releases/tag/v1.9.37)

## Suprminer 1.9.36

Adds NEB (Neural Engine Byte) proof-of-training mining on NVIDIA GPUs (`-a neb`).
Each attempt is one exact integer training step of a small neural network; every
GPU share is checked again with the NEB reference code on the CPU. The 37.6 MB
dataset file is downloaded and hash-checked automatically. All other algorithms
are unchanged from 1.9.35. Portable Linux packages support Ubuntu 20.04 and newer
without system C++ or OpenSSL libraries.

```sh
./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u YOUR_NEB_ADDRESS.rig01 -p x
```

[Download 1.9.36](https://github.com/ocminer/suprminer/releases/tag/v1.9.36) ·
[Release notes](https://github.com/ocminer/suprminer/releases/tag/v1.9.36) ·
[NEB](docs/NEB_RELEASE_GUIDE.md) ·
[Merged mining](MERGED_MINING.md) · [PRL and NOID](docs/PRL_NOID_RELEASE_GUIDE.md) ·
[Quantus](docs/QUANTUS_RELEASE_GUIDE.md) · [Docker and cloud hosting](docker/README.md)

## Historical pre-fork NEB performance — 1.9.36

Measured on Linux with the full release executable on 2026-11-10, stock
clocks, no overclocking. The benchmark rows are the built-in `--neb-test`
benchmark (30 seconds per run, A/B/B/A order, four runs per setting). The pool
rows are averages of the miner's own rate over live mining on
`neb.suprnova.cc:7804` after the first 30 seconds, with every share checked by
the CPU reference. Watts and clocks are GPU averages while hashing.

| GPU | Limit W | Test | MH/s | GPU W | SM MHz | Pool shares |
|---|---:|---|---:|---:|---:|---|
| RTX 5090 | 450 | Benchmark, setting A | 31.43 | 449.4 | 1835 | |
| RTX 5090 | 450 | Benchmark, setting B | **32.91** | 450.1 | 2172 | |
| RTX 5090 | 450 | Default (pool, 15 min) | **32.35** | 450.0 | 2278 | 41 accepted, 0 rejected |
| RTX 5070 Ti | 300 | Default (pool, 10 min) | **18.31** | 299.5 | 2685 | 24 accepted, 0 rejected |

With the same 450 W limit, the RTX 5090 gained 4.7% between the two benchmark configurations. The tested GPUs are listed above.

While mining, the miner used about 0.7% of one CPU core per GPU.

## TAPE / NOID performance — 1.9.35

Measured on Linux with the full release executables on 2026-11-04. Each version
ran twice on the same card in A/B/B/A order: 150 seconds per run, or 210 seconds
for the RTX 3070. The first 40 seconds of mining are excluded. Every submitted
share was checked against an independent CPU reference; rates are measured from
nonce progress on identical captured TAPE work at 50,000,000 hashes per share.
Both versions used an external 810 MHz memory lock. No core offsets or voltage
changes were applied. Watts and clocks below are averages for 1.9.35; watts cover
the GPU, not the whole rig. The 600 W row uses the card's maximum supported limit.

| GPU | Limit W | 1.9.34 MH/s | 1.9.35 MH/s | GPU W | SM MHz | Memory MHz | MH/s/W |
|---|---:|---:|---:|---:|---:|---:|---:|
| RTX 5090 | 600 | 272.09 | **271.31** | 600.0 | 2617 | 810 | 0.452 |
| RTX 5080 #1 | 360 | 143.67 | **143.51** | 331.7 | 2794 | 810 | 0.433 |
| RTX 5080 #2 | 360 | 146.44 | **146.27** | 360.0 | 2849 | 810 | 0.406 |
| RTX 5070 Ti | 300 | 119.00 | **118.63** | 265.5 | 2772 | 810 | 0.447 |
| RTX 3070 | 240 | 50.91 | **50.85** | 238.3 | 1891 | 810 | 0.213 |
| RTX 5090 | 420 | 232.23 | **230.48** | 419.9 | 2362 | 810 | 0.549 |

The main improvement is CPU use and performance when CPU capacity is limited.
Normal peak GPU throughput remains close to 1.9.34; small differences include
normal boost and thermal variation.

In the unrestricted single-GPU runs, 1.9.34 used approximately 100% of one CPU core; 1.9.35 used **0.21–0.27%**.

Additional matched A/B/B/A tests constrained the miner's CPU availability, with
normal memory clocks and a target of 10,000,000 hashes per share. The 5080 used a
360 W limit. The three-GPU test used two 3070s at 240 W each plus a 5080 at 360 W,
with the process restricted to two physical CPU cores. Both tests used desktop
CPUs with software limits; a physical dual-core mining motherboard was not tested.
CPU percentages below are relative to one core, so 200% means two fully used cores.

| CPU-constrained setup | 1.9.34 MH/s | 1.9.35 MH/s | Change | 1.9.34 CPU | 1.9.35 CPU | GPU W, 1.9.34 → 1.9.35 |
|---|---:|---:|---:|---:|---:|---:|
| RTX 5080, 25% of one core | 111.87 | **143.04** | +27.9% | 25.00% | **0.42%** | 267.3 → 345.2 |
| Three GPUs, two cores | 245.74 | **245.39** | — | 199.98% | **0.84%** | 837.7 → 837.7 |

Results depend on the CPU, GPU cooling, power settings and share difficulty.
GTX 16xx / RTX 20xx NOID support is experimental: Turing-targeted arithmetic and
nonce recovery passed checks on a newer GPU, but a physical GTX 1660 Super was
unavailable. No Turing hardware hashrate or compatibility result is claimed.


## Choose a download

| Platform | Package |
|---|---|
| Linux NVIDIA, Ubuntu 20.04+ | Complete `suprminer-1.9.43-linux-x86_64.tar.gz` bundle |
| Linux NVIDIA, Ubuntu 20.04 / 22.04 | Matching `linux-x86_64-u2004` / `u2204` executable; helper is also available separately |
| Linux AMD, Ubuntu 20.04+, Quantus | Optional `quantus-vulkan-linux-x86_64` executable; add `--vulkan` |
| Windows NVIDIA | Native `windows-x86_64-nvidia.zip` |
| Windows AMD / Pascal Quantus | Native `windows-x86_64-quantus-opencl.zip` |
| HiveOS | NVIDIA or OpenCL `_u2004.tar.gz` / `_u2204.tar.gz` custom package |
| mmPOS | NVIDIA or OpenCL `mmpos_1.9.43` external-miner package |
| SMOS | NVIDIA or OpenCL `smos-…-u2004.zip` / `u2204.zip` custom package |
| Docker, Octa.Space, Vast.ai | `ocminersupr/suprminer-base:1.9.46` |

Verify the SHA-256 checksum before installation. Extract complete archives and
keep their supporting files beside the executable. Install the appropriate GPU
driver and choose a package compatible with the rig's OS.

PRL + NOCK requires a Linux NVIDIA package, a compatible pool, CPU capacity and
at least **24 GiB available system RAM**. The Windows miner is native and supports
ordinary PRL; the auxiliary NOCK helper is Linux-only in this release. NOCK
accounting and payouts depend on the pool. OpenCL and Vulkan packages support Quantus.

## Quick start

Replace each placeholder with your own payout address and worker name:

```sh
# PRL
./suprminer-neptune -a pearl -o stratum+tcp://prl.suprnova.cc:3373 -u YOUR_PRL_ADDRESS.rig1 -p x --no-cpu

# PRL + NOCK, Linux NVIDIA with the bundled helper
./suprminer-neptune -a pearl --nock-merge -o stratum+tcp://prl.suprnova.cc:3373 -u 'YOUR_PRL_ADDRESS+YOUR_NOCK_ADDRESS.rig1' -p x --no-cpu

# NOID
./suprminer-neptune -a noid -o stratum+tcp://noid.suprnova.cc:3337 -u YOUR_NOID_ADDRESS.rig1 -p x

# TAPE / Retro Boomer (the NOID algorithm)
./suprminer-neptune -a noid -o stratum+tcp://tape.suprnova.cc:3351 -u YOUR_TAPE_ADDRESS.rig1 -p x --no-cpu

# Quantus
./suprminer-neptune -a quantus -o stratum+ssl://quantus.suprnova.cc:7074 -u YOUR_QUANTUS_ADDRESS.rig1 -p x

# NPT (Neptune Cash) — plain TCP; the username is your pool account
./suprminer-neptune -a npt -o stratum+tcp://npt.suprnova.cc:6453 -u YOUR_POOL_ACCOUNT.rig1 -p x

# NEB 1.0.1 mainnet — Kepler and TESS
./suprminer-neptune -a neb -o stratum+tcp://neb.suprnova.cc:7804 -u YOUR_NEB_ADDRESS.rig1 -p x

# SVY (Solvyren) — port 8484, or stratum+ssl on 8485
./suprminer-neptune -a svy -o stratum+tcp://svy.suprnova.cc:8484 -u YOUR_SVY_ADDRESS.rig1 -p x
```

**NVIDIA driver.** The NVIDIA packages need NVIDIA driver 580 or newer (610 or newer recommended), on Windows and
Linux. With an older driver the cards are still listed and monitored, but mining does not start; the miner then names
the installed driver and the one it needs.

On Windows, use `.\suprminer-neptune.exe` in PowerShell. Add `-d 0,1` to select
GPUs. Stop with Ctrl+C. Use `--help` for all supported options.

## Supported algorithms

| `-a` name | Aliases | Coin / PoW | Backend |
|---|---|---|---|
| `prl` | `pearl`, `pearlhash` | Pearl — follows the pool: noised INT8 GEMM today, FP8 tensor-core GEMM after the upgrade | INT8 scheme: NVIDIA sm_75+; FP8 scheme: RTX 50 / RTX PRO Blackwell |
| `prlold` | `pearlold` | Pearl before the FP8 upgrade only | NVIDIA sm_75+ |
| `sha3t` | `sha3d3`, `bc3`, `bitcoiniii` | BitcoinIII — triple NIST SHA3-256 | NVIDIA + AMD/OpenCL |
| `xelis` | `xel` | Xelis — XelisHash v2 | NVIDIA + CPU |
| `decred` | `dcr` | Decred — BLAKE3 | NVIDIA |
| `verthash` | `vtc`, `vertcoin` | Vertcoin — Verthash (needs `verthash.dat`, `--verthash-data`) | NVIDIA |
| `neoscrypt` | `neo` | NeoScrypt memory-hard | NVIDIA |
| `qhash` | `qtc`, `qubitcoin` | QuBitcoin — quantum-circuit PoW | NVIDIA |
| `quantus` | `poseidon2-goldilocks`, `qpow-poseidon2` | Quantus — Poseidon2 over Goldilocks | NVIDIA + AMD + CPU |
| `gap` | `gapcoin` | Gapcoin — prime gaps | NVIDIA |
| `qubit` | `dgb`, `digibyte-qubit` | DigiByte — Qubit 5-hash chain | NVIDIA |
| `groestl` | `grs`, `groestlcoin` | GroestlCoin — double Groestl-512 | NVIDIA |
| `yescrypt` | `yescryptr32`, `lpepe` | YescryptR32 memory-hard | CPU |
| `sha256mem` | `fairchain`, `fair` | Fairchain — memory-hard sha256mem | NVIDIA |
| `noid` | `parano1d`, `poseidon2b` | NOID / Parano1d — Poseidon2b over GF(2¹²⁸) | NVIDIA sm_80 / sm_86 / sm_89 / sm_90 / sm_120; experimental sm_75 (GTX 16xx / RTX 20xx) |
| `npt` | `neptune`, `neptune-cash` | Neptune Cash — HardforkDelta PoW, negotiated suffix search | NVIDIA sm_80+ (RTX 30xx, CMP 170HX, RTX 40xx/50xx, A100/H100, RTX PRO 6000) |
| `tenrai` | `trai`, `tenq` | Tenrai — TenQ | NVIDIA sm_75+ / AMD OpenCL |
| `neb` | `nebcoin`, `pot` | NEB 1.0.1 — KEP1 Kepler/TESS proof-of-training | NVIDIA sm_75+ / AMD OpenCL |
| `svy` | `solvyren`, `smw`, `mx10` | Solvyren — SMW-16/2048 v1 | NVIDIA RTX 30 / 40 / 50 series and CMP 170HX |

Algorithm support depends on the selected backend and GPU. The PRL/NOID guide
lists their requirements; the NEB guide covers NEB. Saved GPU profiles are selected automatically.

## Mining operating systems

Use the NVIDIA HiveOS, mmPOS or SMOS package for PRL/NOID/NPT/NEB. Configure the algorithm,
pool and your own wallet address in the platform's custom miner settings.
For PRL + NOCK, use the combined wallet format and add `--nock-merge` to extra
arguments. The helper is bundled in the NVIDIA packages.

SMOS packages use its CUSTOM ZIP format. These are custom packages, not a claim
that Suprminer is included in a platform's managed miner list. Package checks and
Linux GPU testing do not replace validation of a particular mining OS installation.

## Docker

```sh
docker run -d --name suprminer --gpus all --restart unless-stopped \
  -e COIN=PRL -e USERNAME=YOUR_PRL_ADDRESS -e WORKER=rig1 \
  ocminersupr/suprminer-base:1.9.46
```

For merged mining, use `USERNAME=YOUR_PRL_ADDRESS+YOUR_NOCK_ADDRESS` and add
`-e EXTRA_ARGS=--nock-merge`. See the Docker guide for all environment settings.

## Status and support

Enable the local statistics API with `--api --api-port 4068`; read
`http://localhost:4068/summary`. Confirm accepted shares after changing a package
or pool. Use the GitHub issue tracker for problems and include the version, OS,
GPU model and relevant log excerpt. Do not post passwords, access tokens or
private configuration files.

Windows packages are compiled natively in GitHub CI and checked with command-line
and CPU protocol tests. Windows GPU mining has not been tested on hardware.
Third-party license notices are included in the downloads.
