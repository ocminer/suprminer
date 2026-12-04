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

## Dual mining: the rule that trips people up

One miner process, two coins: the FIRST coin uses `-a -o -u -p`, the SECOND coin uses the same letters doubled:
`-aa -oo -uu -pp`. If `-u` appears twice the miner stops with a message about two users: change the second one to `-uu`.
Dual mining needs an NVIDIA card.

## Useful options

- `-d 0,1` selects cards (default: all).
- `--power-limit 250,250` sets the board power limit in watts per card (needs administrator / root rights).
- `--api-port 4068` changes the port of the statistics API.
- `./suprminer-neptune --help` lists all options.
