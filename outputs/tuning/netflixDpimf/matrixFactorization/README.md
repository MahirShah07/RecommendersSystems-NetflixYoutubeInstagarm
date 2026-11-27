# Tuning · Film ratings (DPIMF) · Matrix factorization (Netflix-style)

![flowchart](flowchart.png)

## Every configuration tried

| configuration | validation NDCG@10 (full) | HitRate@10 (full) | chosen | settings |
|---|---|---|---|---|
| [0](trial00/README.md) | 0.0402 | 0.0818 |  | dim = 64, l2 = 0.0, lr = 0.001 |
| [1](trial01/README.md) | 0.0360 | 0.0727 |  | dim = 32, l2 = 0.0, lr = 0.003 |
| [2](trial02/README.md) | 0.0406 | 0.0835 |  | dim = 64, l2 = 1e-07, lr = 0.003 |
| [3](trial03/README.md) | 0.0414 | 0.0825 |  | dim = 64, l2 = 1e-07, lr = 0.001 |
| [4](trial04/README.md) | 0.0417 | 0.0830 | yes | dim = 128, l2 = 1e-07, lr = 0.001 |
| [5](trial05/README.md) | 0.0292 | 0.0602 |  | dim = 32, l2 = 1e-05, lr = 0.001 |
| [6](trial06/README.md) | 0.0375 | 0.0725 |  | dim = 32, l2 = 0.0, lr = 0.0003 |
| [7](trial07/README.md) | 0.0292 | 0.0602 |  | dim = 16, l2 = 1e-05, lr = 0.001 |

![scores](trialScores.png)

*Star = the default; red ring = the chosen configuration.*
