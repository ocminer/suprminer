# Suprminer v1.9.68 · Linux GPU benchmarks

The RX 9070 XT reached **200.3 MH/s on Quantus**, up from **160.5 MH/s** with v1.9.66. On NEB Kepler, the RTX 5090 gained **4.35%** and the RTX 5070 Ti gained **4.55%** against v1.9.64.

### NEB · NVIDIA

Linux measurements compare v1.9.64 with the build tested for this release. Each card ran four matched Kepler/TESS block pairs at the same power limit. The table shows the mean of the four 15-second measurements for each block family. Rates vary with the trained model.

| GPU | Power limit | Kepler MH/s, v1.9.64 → tested | TESS MH/s, v1.9.64 → tested |
|---|---:|---:|---:|
| RTX 5090 | 600 W | 784.49 → 818.65 (+4.35%) | 10,743.79 → 10,772.28 (+0.27%) |
| RTX 5070 Ti | 350 W | 272.91 → 285.34 (+4.55%) | 4,931.37 → 4,928.58 (flat) |
| RTX 5080 | 400 W | 356.71 → 355.45 (flat) | 5,926.50 → 5,903.55 (flat) |
| RTX 3070 A | 250 W | 179.81 → 179.62 (flat) | 1,487.27 → 1,485.39 (flat) |
| RTX 3070 B | 250 W | 182.69 → 183.78 (flat) | 1,504.96 → 1,507.72 (flat) |

On a separate 58.75-second TESS visit at height 15667, the RTX 5070 Ti rose from 4,321.87 to 4,514.82 MH/s (+4.46%). The RTX 5080 and RTX 3070 ran within 0.6% of their previous four-pair averages on both block families.

### Quantus · AMD

| GPU | v1.9.66 | Tested build | Gain |
|---|---:|---:|---:|
| RX 9070 XT | 160.5 MH/s | 200.3 MH/s | +24.8% |

Each miner ran for 50 seconds on the same card and pool. The RX 9070 XT and RX 7900 XTX also passed the v1.9.68 Quantus self-test on AMD OpenCL 3581.0. On OpenCL 3649.0, the RX 7600 XT and Instinct MI50 still stop at the Quantus startup self-test, as they did with v1.9.66.

### Quantus · NVIDIA

Paired Linux tests used the normal miner at a fixed batch of 262,144 nonces. The table compares the development builds before and after the change included in v1.9.68. Automatic high-difficulty batches stayed flat on both cards.

| GPU | Power limit | Before | After | Gain |
|---|---:|---:|---:|---:|
| RTX 3070 | 240 W | 271.88 MH/s | 276.79 MH/s | +1.81% |
| RTX 5070 Ti | 350 W | 599.22 MH/s | 614.82 MH/s | +2.60% |

[Download the per-card data](suprminer-1.9.68.csv)
