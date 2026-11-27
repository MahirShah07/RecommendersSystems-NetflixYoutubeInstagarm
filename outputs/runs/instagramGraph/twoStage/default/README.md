# Instagram accounts (Insta-Graph) · Two-stage (YouTube-style) · default settings

## Flowchart of all runs in this folder

![flowchart](flowchart.png)

This folder holds **20 runs**, one per seed. The seeds are fixed in advance (see `combined/seedJustification.md`). Each sub-folder `seedNNN` is one complete run with its own README, figures and logs.

## 1 · Summary over seeds

| metric | mean ± SD | min – max |
|---|---|---|
| HitRate@10, sampled | 0.0718 ± 0.0219 | 0.0485 – 0.1140 |
| NDCG@10, sampled | 0.0383 ± 0.0104 | 0.0275 – 0.0572 |
| HitRate@10, full | 0.0121 ± 0.0058 | 0.0055 – 0.0225 |
| NDCG@10, full | 0.0063 ± 0.0028 | 0.0032 – 0.0128 |
| MRR, full | 0.0055 ± 0.0025 | 0.0030 – 0.0115 |
| training seconds | 16.4496 ± 2.7653 | 13.2346 – 21.6586 |
| epochs | 13.5500 ± 2.8373 | 11.0000 – 19.0000 |

Popularity baseline HitRate@10: sampled 0.0405, full 0.0095. Standard deviations measure *training* randomness (same test users in every run).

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
| [1](seed001/README.md) | 0.0630 | 0.0090 | 0.0051 | 0.0044 | 15.7 | 12 |
| [2](seed002/README.md) | 0.0585 | 0.0080 | 0.0044 | 0.0037 | 15.2 | 12 |
| [3](seed003/README.md) | 0.0635 | 0.0095 | 0.0049 | 0.0039 | 14.8 | 12 |
| [4](seed004/README.md) | 0.1055 | 0.0185 | 0.0089 | 0.0079 | 20.7 | 18 |
| [5](seed005/README.md) | 0.0580 | 0.0055 | 0.0032 | 0.0030 | 15.6 | 12 |
| [6](seed006/README.md) | 0.0635 | 0.0060 | 0.0035 | 0.0030 | 15.5 | 12 |
| [7](seed007/README.md) | 0.0575 | 0.0100 | 0.0051 | 0.0042 | 15.1 | 12 |
| [8](seed008/README.md) | 0.1010 | 0.0225 | 0.0128 | 0.0115 | 20.2 | 17 |
| [9](seed009/README.md) | 0.0640 | 0.0125 | 0.0067 | 0.0056 | 15.5 | 12 |
| [10](seed010/README.md) | 0.0615 | 0.0115 | 0.0066 | 0.0054 | 14.1 | 11 |
| [11](seed011/README.md) | 0.1070 | 0.0220 | 0.0113 | 0.0097 | 21.7 | 18 |
| [12](seed012/README.md) | 0.0545 | 0.0075 | 0.0043 | 0.0037 | 15.2 | 12 |
| [13](seed013/README.md) | 0.0515 | 0.0070 | 0.0037 | 0.0033 | 14.2 | 11 |
| [14](seed014/README.md) | 0.0550 | 0.0070 | 0.0047 | 0.0044 | 14.2 | 12 |
| [15](seed015/README.md) | 0.0935 | 0.0205 | 0.0097 | 0.0083 | 18.4 | 16 |
| [16](seed016/README.md) | 0.0995 | 0.0180 | 0.0082 | 0.0076 | 20.2 | 18 |
| [17](seed017/README.md) | 0.1140 | 0.0195 | 0.0091 | 0.0085 | 21.0 | 19 |
| [18](seed018/README.md) | 0.0485 | 0.0100 | 0.0061 | 0.0055 | 13.2 | 11 |
| [19](seed019/README.md) | 0.0565 | 0.0070 | 0.0040 | 0.0034 | 14.2 | 12 |
| [20](seed020/README.md) | 0.0590 | 0.0095 | 0.0048 | 0.0037 | 14.3 | 12 |
