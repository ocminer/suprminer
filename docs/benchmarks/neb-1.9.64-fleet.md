# Suprminer v1.9.64 NEB benchmarks

These Linux results compare the v1.9.63 setting with the v1.9.64 default on the same physical GPUs. Work is the number of hashes evaluated. One GH is one billion hashes. Each arrow runs from the earlier setting to the new one. [All measurements as CSV](neb-1.9.64-fleet.csv)

## RTX PRO 6000 Blackwell Server Edition and RTX 4070 Ti SUPER

| GPU and test | Kepler work (GH) | TESS work (GH) | Combined result |
|---|---:|---:|---|
| RTX PRO 6000 Blackwell Server Edition, 44 live blocks | 14,739.41 → 14,622.11 (−0.8%) | 17,669.13 → 18,256.23 (+3.3%) | +1.5% expected blocks, weighted by difficulty |
| RTX 4070 Ti SUPER, 285 W, eight replayed pairs | 51.72 → 37.20 (−28.07%) | 319.50 → 450.24 (+40.92%) | 371.22 → 487.44 GH (+31.31%) |

**RTX PRO 6000.** Eight cards ran on the same live jobs. Four ran each setting and the groups swapped halfway through. The work totals are for four cards per setting across 22 Kepler blocks and 22 TESS blocks. Dividing the work on each block by that block’s difficulty-adjusted expected hash count gives 0.10266 → 0.10423 expected blocks. These are expected block counts over the measured jobs.

**RTX 4070 Ti SUPER.** Each pair contained 15 seconds of Kepler and 15 seconds of TESS. Both settings ran twice in reverse order using the same executable and recorded models. The initial cold TESS block brings the full replay to 17 blocks and 396.42 → 512.58 GH (+29.30%). All 27,740 submitted shares passed independent verification.

## RTX 5070 Ti at 350 W

Kepler block 13090 ran for 45 seconds, followed by the first 15 seconds of TESS block 13091.

| Matched runs on the RTX 5070 Ti | Kepler over 45 s (MH/s) | TESS work in the first 15 s (GH) |
|---|---:|---:|
| Four ordinary runs, both orders | 297.72 → 298.96 (+0.4%) | 68.56 → 70.42 (+2.70%) |
| Previous version’s slower TESS start | 298.45 → 299.42 (+0.32%) | 68.36 → 70.18 (+2.66%) |
| Previous version’s faster TESS start | 297.76 → 299.34 (+0.53%) | 70.31 → 70.39 (+0.11%) |

In the ordinary runs, the first five seconds of cold Kepler did 8.34% less work. The full 45-second Kepler visit gained 0.4%. All 16,635 submissions across the RTX 5070 Ti checks passed the independent CPU reference. Rates and gains vary with the block and the duration of each visit.

To try the new setting on another NVIDIA card, use `NEB_LAB_TESS_PREVIEW=1`.
