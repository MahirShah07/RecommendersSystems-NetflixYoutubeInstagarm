# Film ratings (DPIMF) · Two-tower (Instagram-style) · default settings

## Flowchart of all runs in this folder

![flowchart](flowchart.png)

This folder holds **20 runs**, one per seed. The seeds are fixed in advance (see `combined/seedJustification.md`). Each sub-folder `seedNNN` is one complete run with its own README, figures and logs.

## 1 · Summary over seeds

| metric | mean ± SD | min – max |
|---|---|---|
| HitRate@10, sampled | 0.3392 ± 0.0072 | 0.3260 – 0.3535 |
| NDCG@10, sampled | 0.1806 ± 0.0042 | 0.1705 – 0.1869 |
| HitRate@10, full | 0.0740 ± 0.0042 | 0.0660 – 0.0830 |
| NDCG@10, full | 0.0366 ± 0.0028 | 0.0306 – 0.0410 |
| MRR, full | 0.0360 ± 0.0024 | 0.0311 – 0.0397 |
| training seconds | 84.3327 ± 2.5383 | 79.2467 – 90.8923 |
| epochs | 6.0000 ± 0.0000 | 6.0000 – 6.0000 |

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
| [1](seed001/README.md) | 0.3410 | 0.0705 | 0.0334 | 0.0332 | 84.3 | 6 |
| [2](seed002/README.md) | 0.3385 | 0.0675 | 0.0338 | 0.0344 | 83.7 | 6 |
| [3](seed003/README.md) | 0.3305 | 0.0760 | 0.0365 | 0.0352 | 85.0 | 6 |
| [4](seed004/README.md) | 0.3390 | 0.0720 | 0.0375 | 0.0376 | 84.0 | 6 |
| [5](seed005/README.md) | 0.3535 | 0.0765 | 0.0386 | 0.0378 | 85.8 | 6 |
| [6](seed006/README.md) | 0.3260 | 0.0660 | 0.0330 | 0.0336 | 86.0 | 6 |
| [7](seed007/README.md) | 0.3495 | 0.0750 | 0.0367 | 0.0362 | 88.0 | 6 |
| [8](seed008/README.md) | 0.3430 | 0.0830 | 0.0410 | 0.0389 | 87.3 | 6 |
| [9](seed009/README.md) | 0.3455 | 0.0760 | 0.0401 | 0.0397 | 83.3 | 6 |
| [10](seed010/README.md) | 0.3285 | 0.0765 | 0.0377 | 0.0367 | 83.1 | 6 |
| [11](seed011/README.md) | 0.3285 | 0.0730 | 0.0349 | 0.0338 | 84.0 | 6 |
| [12](seed012/README.md) | 0.3350 | 0.0660 | 0.0306 | 0.0311 | 84.9 | 6 |
| [13](seed013/README.md) | 0.3425 | 0.0700 | 0.0321 | 0.0313 | 80.7 | 6 |
| [14](seed014/README.md) | 0.3465 | 0.0750 | 0.0377 | 0.0368 | 81.5 | 6 |
| [15](seed015/README.md) | 0.3340 | 0.0745 | 0.0376 | 0.0368 | 79.2 | 6 |
| [16](seed016/README.md) | 0.3400 | 0.0765 | 0.0377 | 0.0367 | 83.9 | 6 |
| [17](seed017/README.md) | 0.3430 | 0.0760 | 0.0381 | 0.0370 | 90.9 | 6 |
| [18](seed018/README.md) | 0.3425 | 0.0760 | 0.0377 | 0.0370 | 83.6 | 6 |
| [19](seed019/README.md) | 0.3400 | 0.0780 | 0.0391 | 0.0376 | 83.4 | 6 |
| [20](seed020/README.md) | 0.3365 | 0.0760 | 0.0386 | 0.0380 | 84.3 | 6 |
