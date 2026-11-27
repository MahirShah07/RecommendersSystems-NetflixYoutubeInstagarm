# Instagram accounts (Insta-Graph) · Two-tower (Instagram-style) · default settings

## Flowchart of all runs in this folder

![flowchart](flowchart.png)

This folder holds **20 runs**, one per seed. The seeds are fixed in advance (see `combined/seedJustification.md`). Each sub-folder `seedNNN` is one complete run with its own README, figures and logs.

## 1 · Summary over seeds

| metric | mean ± SD | min – max |
|---|---|---|
| HitRate@10, sampled | 0.2571 ± 0.0098 | 0.2380 – 0.2765 |
| NDCG@10, sampled | 0.1399 ± 0.0058 | 0.1248 – 0.1477 |
| HitRate@10, full | 0.0614 ± 0.0054 | 0.0495 – 0.0735 |
| NDCG@10, full | 0.0305 ± 0.0029 | 0.0258 – 0.0363 |
| MRR, full | 0.0295 ± 0.0023 | 0.0261 – 0.0336 |
| training seconds | 20.6537 ± 1.0942 | 18.2726 – 22.5238 |
| epochs | 14.6500 ± 0.6708 | 13.0000 – 15.0000 |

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
| [1](seed001/README.md) | 0.2705 | 0.0555 | 0.0270 | 0.0275 | 21.6 | 15 |
| [2](seed002/README.md) | 0.2490 | 0.0625 | 0.0303 | 0.0282 | 20.7 | 15 |
| [3](seed003/README.md) | 0.2505 | 0.0595 | 0.0296 | 0.0284 | 19.2 | 13 |
| [4](seed004/README.md) | 0.2470 | 0.0655 | 0.0327 | 0.0310 | 21.7 | 15 |
| [5](seed005/README.md) | 0.2380 | 0.0495 | 0.0258 | 0.0266 | 21.1 | 14 |
| [6](seed006/README.md) | 0.2545 | 0.0675 | 0.0353 | 0.0336 | 22.5 | 15 |
| [7](seed007/README.md) | 0.2765 | 0.0570 | 0.0263 | 0.0261 | 21.9 | 15 |
| [8](seed008/README.md) | 0.2680 | 0.0565 | 0.0293 | 0.0302 | 21.3 | 15 |
| [9](seed009/README.md) | 0.2535 | 0.0645 | 0.0332 | 0.0320 | 20.8 | 15 |
| [10](seed010/README.md) | 0.2600 | 0.0610 | 0.0291 | 0.0279 | 21.7 | 15 |
| [11](seed011/README.md) | 0.2535 | 0.0575 | 0.0305 | 0.0306 | 21.5 | 15 |
| [12](seed012/README.md) | 0.2700 | 0.0640 | 0.0323 | 0.0308 | 20.3 | 15 |
| [13](seed013/README.md) | 0.2570 | 0.0735 | 0.0363 | 0.0334 | 20.6 | 15 |
| [14](seed014/README.md) | 0.2710 | 0.0655 | 0.0332 | 0.0320 | 20.7 | 15 |
| [15](seed015/README.md) | 0.2495 | 0.0625 | 0.0301 | 0.0282 | 20.4 | 15 |
| [16](seed016/README.md) | 0.2595 | 0.0655 | 0.0307 | 0.0286 | 19.8 | 15 |
| [17](seed017/README.md) | 0.2545 | 0.0600 | 0.0280 | 0.0268 | 18.7 | 14 |
| [18](seed018/README.md) | 0.2595 | 0.0655 | 0.0332 | 0.0315 | 19.7 | 14 |
| [19](seed019/README.md) | 0.2505 | 0.0550 | 0.0282 | 0.0283 | 20.6 | 15 |
| [20](seed020/README.md) | 0.2505 | 0.0595 | 0.0290 | 0.0278 | 18.3 | 13 |
