# Short videos (MicroLens) · Two-stage (YouTube-style) · default settings

## Flowchart of all runs in this folder

![flowchart](flowchart.png)

This folder holds **20 runs**, one per seed. The seeds are fixed in advance (see `combined/seedJustification.md`). Each sub-folder `seedNNN` is one complete run with its own README, figures and logs.

## 1 · Summary over seeds

| metric | mean ± SD | min – max |
|---|---|---|
| HitRate@10, sampled | 0.0357 ± 0.0021 | 0.0315 – 0.0395 |
| NDCG@10, sampled | 0.0187 ± 0.0009 | 0.0172 – 0.0214 |
| HitRate@10, full | 0.0040 ± 0.0008 | 0.0025 – 0.0055 |
| NDCG@10, full | 0.0020 ± 0.0004 | 0.0011 – 0.0026 |
| MRR, full | 0.0020 ± 0.0004 | 0.0011 – 0.0025 |
| training seconds | 21.5113 ± 0.7660 | 20.3085 – 22.6432 |
| epochs | 8.0000 ± 0.0000 | 8.0000 – 8.0000 |

Popularity baseline HitRate@10: sampled 0.0395, full 0.0045. Standard deviations measure *training* randomness (same test users in every run).

## 2 · Figures

### Every seed

![seeds](seedScatter.png)

*Each dot is one run; the line is the mean and the band ±1 standard deviation.*

### Histogram over seeds

![histogram](seedHistogram.png)

### Learning curves averaged over seeds

![curves](meanLearningCurves.png)

*Mean ± SD of training and validation loss per epoch (only epochs reached by enough seeds).*

### HitRate@K averaged over seeds

![hitrate](hitRateAtKMeanSd.png)

*Mean ± SD over seeds against the popularity baseline.*

## 3 · All seeds

| seed | hitRate10Sampled | hitRate10Full | ndcg10Full | mrrFull | trainingSeconds | epochsTotal |
|---|---|---|---|---|---|---|
| [1](seed001/README.md) | 0.0360 | 0.0045 | 0.0023 | 0.0022 | 21.4 | 8 |
| [2](seed002/README.md) | 0.0335 | 0.0035 | 0.0017 | 0.0018 | 21.1 | 8 |
| [3](seed003/README.md) | 0.0355 | 0.0050 | 0.0019 | 0.0015 | 22.6 | 8 |
| [4](seed004/README.md) | 0.0330 | 0.0030 | 0.0015 | 0.0017 | 21.6 | 8 |
| [5](seed005/README.md) | 0.0355 | 0.0050 | 0.0024 | 0.0022 | 22.4 | 8 |
| [6](seed006/README.md) | 0.0395 | 0.0030 | 0.0011 | 0.0011 | 22.4 | 8 |
| [7](seed007/README.md) | 0.0315 | 0.0030 | 0.0013 | 0.0014 | 22.1 | 8 |
| [8](seed008/README.md) | 0.0350 | 0.0050 | 0.0023 | 0.0020 | 21.2 | 8 |
| [9](seed009/README.md) | 0.0360 | 0.0040 | 0.0022 | 0.0022 | 22.5 | 8 |
| [10](seed010/README.md) | 0.0340 | 0.0040 | 0.0023 | 0.0024 | 22.4 | 8 |
| [11](seed011/README.md) | 0.0350 | 0.0035 | 0.0021 | 0.0021 | 22.6 | 8 |
| [12](seed012/README.md) | 0.0390 | 0.0045 | 0.0021 | 0.0019 | 21.5 | 8 |
| [13](seed013/README.md) | 0.0345 | 0.0045 | 0.0026 | 0.0024 | 21.0 | 8 |
| [14](seed014/README.md) | 0.0385 | 0.0035 | 0.0021 | 0.0024 | 20.3 | 8 |
| [15](seed015/README.md) | 0.0340 | 0.0055 | 0.0024 | 0.0020 | 21.1 | 8 |
| [16](seed016/README.md) | 0.0380 | 0.0040 | 0.0023 | 0.0024 | 20.7 | 8 |
| [17](seed017/README.md) | 0.0350 | 0.0035 | 0.0022 | 0.0025 | 21.2 | 8 |
| [18](seed018/README.md) | 0.0365 | 0.0045 | 0.0019 | 0.0019 | 20.5 | 8 |
| [19](seed019/README.md) | 0.0375 | 0.0035 | 0.0017 | 0.0018 | 20.6 | 8 |
| [20](seed020/README.md) | 0.0365 | 0.0025 | 0.0012 | 0.0014 | 21.0 | 8 |
