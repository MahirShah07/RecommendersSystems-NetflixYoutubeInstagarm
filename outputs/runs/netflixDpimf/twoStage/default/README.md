# Film ratings (DPIMF) · Two-stage (YouTube-style) · default settings

## Flowchart of all runs in this folder

![flowchart](flowchart.png)

This folder holds **20 runs**, one per seed. The seeds are fixed in advance (see `combined/seedJustification.md`). Each sub-folder `seedNNN` is one complete run with its own README, figures and logs.

## 1 · Summary over seeds

| metric | mean ± SD | min – max |
|---|---|---|
| HitRate@10, sampled | 0.3254 ± 0.0058 | 0.3145 – 0.3345 |
| NDCG@10, sampled | 0.1781 ± 0.0027 | 0.1730 – 0.1838 |
| HitRate@10, full | 0.0765 ± 0.0051 | 0.0685 – 0.0855 |
| NDCG@10, full | 0.0379 ± 0.0027 | 0.0327 – 0.0414 |
| MRR, full | 0.0340 ± 0.0021 | 0.0295 – 0.0368 |
| training seconds | 112.7661 ± 14.9211 | 97.8820 – 142.4377 |
| epochs | 10.3000 ± 1.4546 | 9.0000 – 13.0000 |

Popularity baseline HitRate@10: sampled 0.2175, full 0.0610. Standard deviations measure *training* randomness (same test users in every run).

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
| [1](seed001/README.md) | 0.3235 | 0.0780 | 0.0398 | 0.0364 | 140.6 | 13 |
| [2](seed002/README.md) | 0.3270 | 0.0685 | 0.0350 | 0.0327 | 107.1 | 10 |
| [3](seed003/README.md) | 0.3155 | 0.0770 | 0.0382 | 0.0340 | 110.7 | 10 |
| [4](seed004/README.md) | 0.3240 | 0.0690 | 0.0327 | 0.0295 | 101.1 | 9 |
| [5](seed005/README.md) | 0.3280 | 0.0775 | 0.0391 | 0.0354 | 131.4 | 12 |
| [6](seed006/README.md) | 0.3270 | 0.0750 | 0.0375 | 0.0342 | 142.4 | 13 |
| [7](seed007/README.md) | 0.3240 | 0.0735 | 0.0350 | 0.0314 | 111.4 | 10 |
| [8](seed008/README.md) | 0.3300 | 0.0825 | 0.0401 | 0.0350 | 113.0 | 10 |
| [9](seed009/README.md) | 0.3345 | 0.0815 | 0.0411 | 0.0366 | 108.9 | 10 |
| [10](seed010/README.md) | 0.3280 | 0.0830 | 0.0407 | 0.0356 | 101.6 | 9 |
| [11](seed011/README.md) | 0.3145 | 0.0710 | 0.0365 | 0.0337 | 100.8 | 9 |
| [12](seed012/README.md) | 0.3295 | 0.0780 | 0.0364 | 0.0316 | 97.9 | 9 |
| [13](seed013/README.md) | 0.3220 | 0.0725 | 0.0363 | 0.0329 | 100.9 | 9 |
| [14](seed014/README.md) | 0.3310 | 0.0715 | 0.0352 | 0.0323 | 118.1 | 11 |
| [15](seed015/README.md) | 0.3175 | 0.0810 | 0.0414 | 0.0368 | 98.2 | 9 |
| [16](seed016/README.md) | 0.3285 | 0.0810 | 0.0412 | 0.0367 | 98.5 | 9 |
| [17](seed017/README.md) | 0.3315 | 0.0725 | 0.0341 | 0.0309 | 140.1 | 13 |
| [18](seed018/README.md) | 0.3160 | 0.0715 | 0.0379 | 0.0359 | 118.0 | 11 |
| [19](seed019/README.md) | 0.3320 | 0.0855 | 0.0411 | 0.0350 | 99.2 | 9 |
| [20](seed020/README.md) | 0.3245 | 0.0810 | 0.0380 | 0.0328 | 115.2 | 11 |
