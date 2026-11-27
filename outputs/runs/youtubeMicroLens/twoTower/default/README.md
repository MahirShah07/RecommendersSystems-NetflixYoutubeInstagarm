# Short videos (MicroLens) · Two-tower (Instagram-style) · default settings

## Flowchart of all runs in this folder

![flowchart](flowchart.png)

This folder holds **20 runs**, one per seed. The seeds are fixed in advance (see `combined/seedJustification.md`). Each sub-folder `seedNNN` is one complete run with its own README, figures and logs.

## 1 · Summary over seeds

| metric | mean ± SD | min – max |
|---|---|---|
| HitRate@10, sampled | 0.0356 ± 0.0024 | 0.0320 – 0.0405 |
| NDCG@10, sampled | 0.0187 ± 0.0011 | 0.0164 – 0.0203 |
| HitRate@10, full | 0.0040 ± 0.0012 | 0.0020 – 0.0065 |
| NDCG@10, full | 0.0020 ± 0.0005 | 0.0012 – 0.0029 |
| MRR, full | 0.0024 ± 0.0004 | 0.0018 – 0.0029 |
| training seconds | 11.1877 ± 0.3609 | 10.4487 – 11.9670 |
| epochs | 3.0000 ± 0.0000 | 3.0000 – 3.0000 |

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
| [1](seed001/README.md) | 0.0385 | 0.0045 | 0.0021 | 0.0024 | 11.2 | 3 |
| [2](seed002/README.md) | 0.0405 | 0.0045 | 0.0026 | 0.0029 | 10.9 | 3 |
| [3](seed003/README.md) | 0.0335 | 0.0050 | 0.0023 | 0.0025 | 12.0 | 3 |
| [4](seed004/README.md) | 0.0355 | 0.0040 | 0.0018 | 0.0022 | 11.5 | 3 |
| [5](seed005/README.md) | 0.0330 | 0.0045 | 0.0018 | 0.0020 | 11.2 | 3 |
| [6](seed006/README.md) | 0.0370 | 0.0025 | 0.0012 | 0.0019 | 11.4 | 3 |
| [7](seed007/README.md) | 0.0345 | 0.0035 | 0.0018 | 0.0023 | 11.4 | 3 |
| [8](seed008/README.md) | 0.0370 | 0.0050 | 0.0025 | 0.0026 | 11.2 | 3 |
| [9](seed009/README.md) | 0.0365 | 0.0045 | 0.0023 | 0.0027 | 11.4 | 3 |
| [10](seed010/README.md) | 0.0355 | 0.0055 | 0.0026 | 0.0027 | 11.0 | 3 |
| [11](seed011/README.md) | 0.0360 | 0.0035 | 0.0020 | 0.0025 | 11.5 | 3 |
| [12](seed012/README.md) | 0.0390 | 0.0020 | 0.0012 | 0.0021 | 11.5 | 3 |
| [13](seed013/README.md) | 0.0345 | 0.0045 | 0.0024 | 0.0029 | 11.4 | 3 |
| [14](seed014/README.md) | 0.0325 | 0.0065 | 0.0029 | 0.0027 | 11.1 | 3 |
| [15](seed015/README.md) | 0.0320 | 0.0045 | 0.0024 | 0.0027 | 11.2 | 3 |
| [16](seed016/README.md) | 0.0325 | 0.0030 | 0.0014 | 0.0020 | 11.2 | 3 |
| [17](seed017/README.md) | 0.0350 | 0.0045 | 0.0017 | 0.0018 | 10.4 | 3 |
| [18](seed018/README.md) | 0.0350 | 0.0040 | 0.0016 | 0.0020 | 10.7 | 3 |
| [19](seed019/README.md) | 0.0390 | 0.0020 | 0.0014 | 0.0023 | 10.8 | 3 |
| [20](seed020/README.md) | 0.0350 | 0.0020 | 0.0012 | 0.0019 | 10.6 | 3 |
