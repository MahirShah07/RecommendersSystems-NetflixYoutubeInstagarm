# Instagram posts (InstaPer) · Two-stage (YouTube-style) · default settings

## Flowchart of all runs in this folder

![flowchart](flowchart.png)

This folder holds **20 runs**, one per seed. The seeds are fixed in advance (see `combined/seedJustification.md`). Each sub-folder `seedNNN` is one complete run with its own README, figures and logs.

## 1 · Summary over seeds

| metric | mean ± SD | min – max |
|---|---|---|
| HitRate@10, sampled | 0.0016 ± 0.0033 | 0.0000 – 0.0081 |
| NDCG@10, sampled | 0.0006 ± 0.0012 | 0.0000 – 0.0035 |
| HitRate@10, full | 0.0016 ± 0.0033 | 0.0000 – 0.0081 |
| NDCG@10, full | 0.0006 ± 0.0012 | 0.0000 – 0.0035 |
| MRR, full | 0.0036 ± 0.0007 | 0.0026 – 0.0056 |
| training seconds | 4.8018 ± 0.8571 | 3.3417 – 5.7009 |
| epochs | 29.8500 ± 0.3663 | 29.0000 – 30.0000 |

Popularity baseline HitRate@10: sampled 0.0000, full 0.0000. Standard deviations measure *training* randomness (same test users in every run).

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
| [1](seed001/README.md) | 0.0081 | 0.0081 | 0.0023 | 0.0036 | 5.6 | 29 |
| [2](seed002/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0041 | 4.9 | 30 |
| [3](seed003/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0040 | 4.9 | 29 |
| [4](seed004/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0037 | 5.4 | 30 |
| [5](seed005/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0033 | 5.2 | 30 |
| [6](seed006/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0027 | 4.9 | 30 |
| [7](seed007/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0026 | 5.6 | 30 |
| [8](seed008/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0034 | 3.6 | 30 |
| [9](seed009/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0032 | 5.3 | 30 |
| [10](seed010/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0038 | 5.1 | 30 |
| [11](seed011/README.md) | 0.0081 | 0.0081 | 0.0035 | 0.0056 | 5.7 | 30 |
| [12](seed012/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0031 | 5.1 | 29 |
| [13](seed013/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0031 | 5.6 | 30 |
| [14](seed014/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0035 | 5.4 | 30 |
| [15](seed015/README.md) | 0.0081 | 0.0081 | 0.0027 | 0.0041 | 5.3 | 30 |
| [16](seed016/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0033 | 5.1 | 30 |
| [17](seed017/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0035 | 3.3 | 30 |
| [18](seed018/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0031 | 3.4 | 30 |
| [19](seed019/README.md) | 0.0081 | 0.0081 | 0.0027 | 0.0045 | 3.4 | 30 |
| [20](seed020/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0031 | 3.4 | 30 |
