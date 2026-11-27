# Instagram posts (InstaPer) · Matrix factorization (Netflix-style) · default settings

## Flowchart of all runs in this folder

![flowchart](flowchart.png)

This folder holds **20 runs**, one per seed. The seeds are fixed in advance (see `combined/seedJustification.md`). Each sub-folder `seedNNN` is one complete run with its own README, figures and logs.

## 1 · Summary over seeds

| metric | mean ± SD | min – max |
|---|---|---|
| HitRate@10, sampled | 0.0048 ± 0.0061 | 0.0000 – 0.0161 |
| NDCG@10, sampled | 0.0016 ± 0.0020 | 0.0000 – 0.0054 |
| HitRate@10, full | 0.0048 ± 0.0061 | 0.0000 – 0.0161 |
| NDCG@10, full | 0.0016 ± 0.0020 | 0.0000 – 0.0052 |
| MRR, full | 0.0063 ± 0.0010 | 0.0050 – 0.0084 |
| training seconds | 2.2497 ± 0.4288 | 1.5528 – 2.7606 |
| epochs | 15.0000 ± 0.0000 | 15.0000 – 15.0000 |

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
| [1](seed001/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0050 | 2.8 | 15 |
| [2](seed002/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0055 | 2.1 | 15 |
| [3](seed003/README.md) | 0.0161 | 0.0161 | 0.0050 | 0.0082 | 2.7 | 15 |
| [4](seed004/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0060 | 2.6 | 15 |
| [5](seed005/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0056 | 2.4 | 15 |
| [6](seed006/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0053 | 2.3 | 15 |
| [7](seed007/README.md) | 0.0081 | 0.0081 | 0.0035 | 0.0079 | 2.4 | 15 |
| [8](seed008/README.md) | 0.0161 | 0.0161 | 0.0050 | 0.0084 | 1.6 | 15 |
| [9](seed009/README.md) | 0.0081 | 0.0081 | 0.0023 | 0.0062 | 2.4 | 15 |
| [10](seed010/README.md) | 0.0081 | 0.0081 | 0.0035 | 0.0063 | 2.5 | 15 |
| [11](seed011/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0057 | 2.6 | 15 |
| [12](seed012/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0051 | 2.4 | 15 |
| [13](seed013/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0057 | 2.5 | 15 |
| [14](seed014/README.md) | 0.0081 | 0.0081 | 0.0024 | 0.0065 | 2.6 | 15 |
| [15](seed015/README.md) | 0.0081 | 0.0081 | 0.0023 | 0.0067 | 2.7 | 15 |
| [16](seed016/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0062 | 2.4 | 15 |
| [17](seed017/README.md) | 0.0081 | 0.0081 | 0.0027 | 0.0070 | 1.6 | 15 |
| [18](seed018/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0062 | 1.6 | 15 |
| [19](seed019/README.md) | 0.0161 | 0.0161 | 0.0052 | 0.0073 | 1.6 | 15 |
| [20](seed020/README.md) | 0.0000 | 0.0000 | 0.0000 | 0.0062 | 1.6 | 15 |
