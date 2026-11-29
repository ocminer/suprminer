# Suprminer v1.9.66 — Neptune (NPT) before/after

Measured against v1.9.64 on the same card and the same job, at the same power limit, on Linux. Each rate is the ordinary-CLI Neptune hashrate on that card.

| GPU | Power limit | NPT v1.9.64 (MH/s) | NPT v1.9.66 (MH/s) | Change |
|---|---|---|---|---|
| RTX 5090 | 600 W | 441.59 | 563.88 | +27.69% |
| RTX 5080 | 400 W | 234.98 | 306.50 | +30.43% |
| RTX 5070 Ti | 350 W | 190.62 | 250.54 | +31.43% |
| RTX 3070 | 250 W | 82.46 | 98.81 | +19.82% |
| RTX 3070 (second card) | 250 W | 83.13 | 99.71 | +19.94% |

NVIDIA Ampere and newer are supported (RTX 30/40/50, CMP 170HX, A100, H100). Neptune now ships as an encrypted device image, the same protection as our other modern kernels, and the NVIDIA Linux download is about 17.6% smaller than v1.9.64.
