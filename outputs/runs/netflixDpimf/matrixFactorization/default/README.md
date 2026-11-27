# Film ratings (DPIMF) · Matrix factorization (Netflix-style) · default settings

## Flowchart of all runs in this folder

![flowchart](flowchart.png)

This folder holds **20 runs**, one per seed. The seeds are fixed in advance (see `combined/seedJustification.md`). Each sub-folder `seedNNN` is one complete run with its own README, figures and logs.

## 1 · Summary over seeds

| metric | mean ± SD | min – max |
|---|---|---|
| HitRate@10, sampled | 0.3579 ± 0.0066 | 0.3415 – 0.3710 |
| NDCG@10, sampled | 0.1954 ± 0.0039 | 0.1889 – 0.2011 |
| HitRate@10, full | 0.0864 ± 0.0049 | 0.0765 – 0.0935 |
| NDCG@10, full | 0.0435 ± 0.0024 | 0.0380 – 0.0471 |
| MRR, full | 0.0415 ± 0.0019 | 0.0377 – 0.0450 |
| training seconds | 99.6058 ± 3.4470 | 95.1539 – 110.3926 |
| epochs | 11.0000 ± 0.0000 | 11.0000 – 11.0000 |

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
| [1](seed001/README.md) | 0.3710 | 0.0850 | 0.0441 | 0.0428 | 99.7 | 11 |
| [2](seed002/README.md) | 0.3510 | 0.0845 | 0.0426 | 0.0405 | 98.6 | 11 |
| [3](seed003/README.md) | 0.3555 | 0.0790 | 0.0411 | 0.0407 | 100.5 | 11 |
| [4](seed004/README.md) | 0.3600 | 0.0935 | 0.0460 | 0.0424 | 99.7 | 11 |
| [5](seed005/README.md) | 0.3615 | 0.0895 | 0.0471 | 0.0450 | 102.0 | 11 |
| [6](seed006/README.md) | 0.3575 | 0.0830 | 0.0409 | 0.0389 | 101.4 | 11 |
| [7](seed007/README.md) | 0.3650 | 0.0885 | 0.0443 | 0.0423 | 103.8 | 11 |
| [8](seed008/README.md) | 0.3690 | 0.0915 | 0.0452 | 0.0423 | 100.8 | 11 |
| [9](seed009/README.md) | 0.3525 | 0.0915 | 0.0456 | 0.0425 | 98.2 | 11 |
| [10](seed010/README.md) | 0.3570 | 0.0880 | 0.0436 | 0.0412 | 99.0 | 11 |
| [11](seed011/README.md) | 0.3525 | 0.0860 | 0.0453 | 0.0437 | 98.2 | 11 |
| [12](seed012/README.md) | 0.3415 | 0.0890 | 0.0430 | 0.0399 | 102.0 | 11 |
| [13](seed013/README.md) | 0.3600 | 0.0820 | 0.0402 | 0.0386 | 96.9 | 11 |
| [14](seed014/README.md) | 0.3615 | 0.0835 | 0.0431 | 0.0419 | 97.3 | 11 |
| [15](seed015/README.md) | 0.3615 | 0.0895 | 0.0465 | 0.0442 | 95.2 | 11 |
| [16](seed016/README.md) | 0.3560 | 0.0910 | 0.0450 | 0.0418 | 100.2 | 11 |
| [17](seed017/README.md) | 0.3590 | 0.0765 | 0.0380 | 0.0377 | 110.4 | 11 |
| [18](seed018/README.md) | 0.3540 | 0.0800 | 0.0403 | 0.0398 | 95.6 | 11 |
| [19](seed019/README.md) | 0.3595 | 0.0935 | 0.0459 | 0.0429 | 96.9 | 11 |
| [20](seed020/README.md) | 0.3525 | 0.0830 | 0.0430 | 0.0415 | 95.8 | 11 |
