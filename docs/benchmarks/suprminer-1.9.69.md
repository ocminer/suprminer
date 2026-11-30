# Suprminer v1.9.69 · PRL FP8 (PearlHash) Linux benchmarks

A new K=1024 search specialization makes PRL FP8 (PearlHash) faster on every Blackwell card, and each mining worker now uses about 2 GiB less system memory. The RTX 5070 Ti gained **2.49%** and the RTX 5090 gained **1.38%** on the public PRL pool. The PRL FP8 device code stays encrypted, like the other modern kernels.

### PRL FP8 · NVIDIA Blackwell

Each card mined PRL FP8 (`-a pearl`) on the public PRL V4 pool at stock clocks. Figures are A/B/A bracketed against the v1.9.68 kernel on the same card; the K=1024 search is the v1.9.69 default and `PEARL_FP8_K1024=0` restores the previous kernel. Every share verified, with 0 rejected.

| GPU | Power limit | v1.9.68 TH/s | v1.9.69 TH/s | Change |
|---|---:|---:|---:|---:|
| RTX 5090 | 600 W | 356.40 | 361.30 | +1.38% |
| RTX 5080 | 400 W | 196.00 | 198.30 | +1.17% |
| RTX 5070 Ti | 350 W | 174.65 | 179.00 | +2.49% |
| RTX PRO 6000 Blackwell | 600 W | 389.60 | 394.70 | +1.31% |

The RTX PRO 6000 Blackwell is also efficient at a lower power limit: **0.852 TH/W at 400 W**, 0.721 TH/W at 525 W and 0.655 TH/W at 600 W.

### Lower host memory

PRL FP8 mining now uses about 2 GiB less system RAM per worker at the same hashrate, so eight workers fit under 4 GB of system memory. The faster-host option `PEARL_FP8_DEFER_A_SYNC=1` adds about 0.7–1.0% on the RTX 5080 and RTX 5070 Ti.

[Download the per-card data](suprminer-1.9.69.csv)

PRL has a 0% miner fee. The Suprnova PRL pool charges a 1% PPLNS fee. [PRL pool](https://prl.suprnova.cc/) · [Discord](https://discord.gg/29RHZwvVPN) · [All downloads](https://github.com/ocminer/suprminer/releases/tag/v1.9.69)
