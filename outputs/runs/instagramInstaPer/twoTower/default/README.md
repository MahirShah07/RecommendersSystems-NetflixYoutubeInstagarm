# Instagram posts (InstaPer) · Two-tower (Instagram-style) · default settings

## Flowchart of all runs in this folder

![flowchart](flowchart.png)

This folder holds **20 runs**, one per seed. The seeds are fixed in advance (see `combined/seedJustification.md`). Each sub-folder `seedNNN` is one complete run with its own README, figures and logs.

## 1 · Summary over seeds

| metric | mean ± SD | min – max |
|---|---|---|
| HitRate@10, sampled | 0.0177 ± 0.0077 | 0.0081 – 0.0323 |
| NDCG@10, sampled | 0.0077 ± 0.0030 | 0.0025 – 0.0133 |
| HitRate@10, full | 0.0173 ± 0.0075 | 0.0081 – 0.0323 |
| NDCG@10, full | 0.0076 ± 0.0031 | 0.0025 – 0.0133 |
| MRR, full | 0.0118 ± 0.0028 | 0.0078 – 0.0175 |
| training seconds | 1.5752 ± 0.2796 | 1.2108 – 2.3459 |
| epochs | 3.1000 ± 0.3078 | 3.0000 – 4.0000 |

Popularity baseline HitRate@10: sampled 0.0000, full 0.0000. Standard deviations measure *training* randomness (same test users in every run).

## 2 · Figures

### Every seed

![seeds](seedScatter.png)

*Each dot is one run; the line is the mean and the band ±1 standard deviation.*

### Histogram over seeds

![histogram](seedHistogram.png)

### HitRate@K averaged over seeds

![hitrate](hitRateAtKMeanSd.png)

*Mean ± SD over seeds against the popularity baseline.*

## 3 · All seeds

> Tuning kept the default settings, so these are the very same runs as in [`../tuned/`](../tuned/README.md).

| seed | hitRate10Sampled | hitRate10Full | ndcg10Full | mrrFull | trainingSeconds | epochsTotal |
|---|---|---|---|---|---|---|
| [1](../tuned/seed001/README.md) | 0.0161 | 0.0161 | 0.0060 | 0.0117 | 1.6 | 3 |
| [2](../tuned/seed002/README.md) | 0.0323 | 0.0323 | 0.0133 | 0.0153 | 1.5 | 3 |
| [3](../tuned/seed003/README.md) | 0.0242 | 0.0242 | 0.0092 | 0.0126 | 2.3 | 3 |
| [4](../tuned/seed004/README.md) | 0.0081 | 0.0081 | 0.0051 | 0.0107 | 1.6 | 3 |
| [5](../tuned/seed005/README.md) | 0.0081 | 0.0081 | 0.0051 | 0.0111 | 1.7 | 3 |
| [6](../tuned/seed006/README.md) | 0.0242 | 0.0242 | 0.0098 | 0.0121 | 1.8 | 4 |
| [7](../tuned/seed007/README.md) | 0.0161 | 0.0161 | 0.0091 | 0.0133 | 1.8 | 3 |
| [8](../tuned/seed008/README.md) | 0.0081 | 0.0081 | 0.0031 | 0.0094 | 1.3 | 3 |
| [9](../tuned/seed009/README.md) | 0.0161 | 0.0161 | 0.0102 | 0.0137 | 1.6 | 4 |
| [10](../tuned/seed010/README.md) | 0.0242 | 0.0161 | 0.0050 | 0.0084 | 1.7 | 3 |
| [11](../tuned/seed011/README.md) | 0.0242 | 0.0242 | 0.0072 | 0.0099 | 1.5 | 3 |
| [12](../tuned/seed012/README.md) | 0.0323 | 0.0323 | 0.0102 | 0.0102 | 1.7 | 3 |
| [13](../tuned/seed013/README.md) | 0.0161 | 0.0161 | 0.0051 | 0.0095 | 1.9 | 3 |
| [14](../tuned/seed014/README.md) | 0.0081 | 0.0081 | 0.0025 | 0.0078 | 1.6 | 3 |
| [15](../tuned/seed015/README.md) | 0.0161 | 0.0161 | 0.0055 | 0.0094 | 1.5 | 3 |
| [16](../tuned/seed016/README.md) | 0.0161 | 0.0161 | 0.0067 | 0.0112 | 1.4 | 3 |
| [17](../tuned/seed017/README.md) | 0.0242 | 0.0242 | 0.0133 | 0.0175 | 1.2 | 3 |
| [18](../tuned/seed018/README.md) | 0.0161 | 0.0161 | 0.0058 | 0.0099 | 1.2 | 3 |
| [19](../tuned/seed019/README.md) | 0.0081 | 0.0081 | 0.0081 | 0.0163 | 1.2 | 3 |
| [20](../tuned/seed020/README.md) | 0.0161 | 0.0161 | 0.0112 | 0.0166 | 1.2 | 3 |
