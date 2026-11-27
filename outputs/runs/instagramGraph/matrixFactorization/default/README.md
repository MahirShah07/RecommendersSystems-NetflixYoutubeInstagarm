# Instagram accounts (Insta-Graph) · Matrix factorization (Netflix-style) · default settings

## Flowchart of all runs in this folder

![flowchart](flowchart.png)

This folder holds **20 runs**, one per seed. The seeds are fixed in advance (see `combined/seedJustification.md`). Each sub-folder `seedNNN` is one complete run with its own README, figures and logs.

## 1 · Summary over seeds

| metric | mean ± SD | min – max |
|---|---|---|
| HitRate@10, sampled | 0.2672 ± 0.0062 | 0.2575 – 0.2800 |
| NDCG@10, sampled | 0.1537 ± 0.0032 | 0.1478 – 0.1598 |
| HitRate@10, full | 0.0769 ± 0.0047 | 0.0675 – 0.0855 |
| NDCG@10, full | 0.0389 ± 0.0021 | 0.0342 – 0.0434 |
| MRR, full | 0.0356 ± 0.0015 | 0.0328 – 0.0381 |
| training seconds | 13.9652 ± 0.3538 | 13.2404 – 14.5849 |
| epochs | 15.0000 ± 0.0000 | 15.0000 – 15.0000 |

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
| [1](seed001/README.md) | 0.2705 | 0.0825 | 0.0416 | 0.0375 | 14.2 | 15 |
| [2](seed002/README.md) | 0.2575 | 0.0770 | 0.0372 | 0.0333 | 13.8 | 15 |
| [3](seed003/README.md) | 0.2625 | 0.0790 | 0.0395 | 0.0355 | 14.4 | 15 |
| [4](seed004/README.md) | 0.2800 | 0.0800 | 0.0409 | 0.0375 | 13.9 | 15 |
| [5](seed005/README.md) | 0.2590 | 0.0675 | 0.0342 | 0.0328 | 13.9 | 15 |
| [6](seed006/README.md) | 0.2655 | 0.0785 | 0.0386 | 0.0350 | 14.3 | 15 |
| [7](seed007/README.md) | 0.2780 | 0.0730 | 0.0377 | 0.0359 | 14.3 | 15 |
| [8](seed008/README.md) | 0.2725 | 0.0810 | 0.0393 | 0.0347 | 13.7 | 15 |
| [9](seed009/README.md) | 0.2665 | 0.0820 | 0.0414 | 0.0369 | 14.3 | 15 |
| [10](seed010/README.md) | 0.2705 | 0.0795 | 0.0395 | 0.0357 | 14.5 | 15 |
| [11](seed011/README.md) | 0.2605 | 0.0695 | 0.0358 | 0.0338 | 14.6 | 15 |
| [12](seed012/README.md) | 0.2650 | 0.0790 | 0.0391 | 0.0350 | 13.8 | 15 |
| [13](seed013/README.md) | 0.2675 | 0.0760 | 0.0382 | 0.0351 | 13.2 | 15 |
| [14](seed014/README.md) | 0.2665 | 0.0775 | 0.0402 | 0.0370 | 13.9 | 15 |
| [15](seed015/README.md) | 0.2655 | 0.0855 | 0.0434 | 0.0381 | 13.4 | 15 |
| [16](seed016/README.md) | 0.2620 | 0.0760 | 0.0376 | 0.0336 | 13.7 | 15 |
| [17](seed017/README.md) | 0.2630 | 0.0725 | 0.0375 | 0.0353 | 13.9 | 15 |
| [18](seed018/README.md) | 0.2705 | 0.0715 | 0.0390 | 0.0374 | 13.6 | 15 |
| [19](seed019/README.md) | 0.2635 | 0.0720 | 0.0374 | 0.0355 | 13.8 | 15 |
| [20](seed020/README.md) | 0.2770 | 0.0785 | 0.0394 | 0.0357 | 13.9 | 15 |
