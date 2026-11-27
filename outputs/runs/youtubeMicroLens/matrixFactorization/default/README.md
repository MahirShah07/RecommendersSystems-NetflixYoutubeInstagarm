# Short videos (MicroLens) · Matrix factorization (Netflix-style) · default settings

## Flowchart of all runs in this folder

![flowchart](flowchart.png)

This folder holds **20 runs**, one per seed. The seeds are fixed in advance (see `combined/seedJustification.md`). Each sub-folder `seedNNN` is one complete run with its own README, figures and logs.

## 1 · Summary over seeds

| metric | mean ± SD | min – max |
|---|---|---|
| HitRate@10, sampled | 0.0592 ± 0.0034 | 0.0535 – 0.0665 |
| NDCG@10, sampled | 0.0344 ± 0.0021 | 0.0310 – 0.0380 |
| HitRate@10, full | 0.0102 ± 0.0019 | 0.0070 – 0.0155 |
| NDCG@10, full | 0.0051 ± 0.0009 | 0.0036 – 0.0075 |
| MRR, full | 0.0051 ± 0.0007 | 0.0042 – 0.0067 |
| training seconds | 21.1803 ± 0.5115 | 20.4632 – 22.3912 |
| epochs | 10.0000 ± 0.0000 | 10.0000 – 10.0000 |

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
| [1](seed001/README.md) | 0.0610 | 0.0095 | 0.0051 | 0.0053 | 22.0 | 10 |
| [2](seed002/README.md) | 0.0545 | 0.0095 | 0.0052 | 0.0052 | 20.6 | 10 |
| [3](seed003/README.md) | 0.0640 | 0.0090 | 0.0043 | 0.0047 | 21.0 | 10 |
| [4](seed004/README.md) | 0.0575 | 0.0100 | 0.0052 | 0.0054 | 21.2 | 10 |
| [5](seed005/README.md) | 0.0600 | 0.0100 | 0.0048 | 0.0049 | 21.6 | 10 |
| [6](seed006/README.md) | 0.0565 | 0.0125 | 0.0054 | 0.0048 | 21.9 | 10 |
| [7](seed007/README.md) | 0.0580 | 0.0105 | 0.0052 | 0.0051 | 21.0 | 10 |
| [8](seed008/README.md) | 0.0570 | 0.0090 | 0.0047 | 0.0051 | 21.3 | 10 |
| [9](seed009/README.md) | 0.0585 | 0.0080 | 0.0041 | 0.0044 | 21.4 | 10 |
| [10](seed010/README.md) | 0.0630 | 0.0100 | 0.0051 | 0.0052 | 21.5 | 10 |
| [11](seed011/README.md) | 0.0585 | 0.0095 | 0.0052 | 0.0053 | 21.2 | 10 |
| [12](seed012/README.md) | 0.0615 | 0.0155 | 0.0075 | 0.0067 | 20.5 | 10 |
| [13](seed013/README.md) | 0.0555 | 0.0100 | 0.0048 | 0.0050 | 20.8 | 10 |
| [14](seed014/README.md) | 0.0580 | 0.0080 | 0.0041 | 0.0043 | 20.8 | 10 |
| [15](seed015/README.md) | 0.0620 | 0.0110 | 0.0062 | 0.0064 | 22.4 | 10 |
| [16](seed016/README.md) | 0.0665 | 0.0130 | 0.0064 | 0.0061 | 21.5 | 10 |
| [17](seed017/README.md) | 0.0610 | 0.0100 | 0.0050 | 0.0052 | 20.7 | 10 |
| [18](seed018/README.md) | 0.0550 | 0.0095 | 0.0045 | 0.0044 | 20.7 | 10 |
| [19](seed019/README.md) | 0.0620 | 0.0115 | 0.0050 | 0.0047 | 20.8 | 10 |
| [20](seed020/README.md) | 0.0535 | 0.0070 | 0.0036 | 0.0042 | 20.7 | 10 |
