# Tuning · Film ratings (DPIMF) · Two-tower (Instagram-style)

![flowchart](flowchart.png)

## Every configuration tried

| configuration | validation NDCG@10 (full) | HitRate@10 (full) | chosen | settings |
|---|---|---|---|---|
| [0](trial00/README.md) | 0.0345 | 0.0710 |  | dim = 64, hidden = 128, lr = 0.001, tempInit = 10.0 |
| [1](trial01/README.md) | 0.0369 | 0.0733 | yes | dim = 128, hidden = 256, lr = 0.001, tempInit = 10.0 |
| [2](trial02/README.md) | 0.0356 | 0.0725 |  | dim = 32, hidden = 128, lr = 0.0003, tempInit = 10.0 |
| [3](trial03/README.md) | 0.0366 | 0.0750 |  | dim = 128, hidden = 128, lr = 0.001, tempInit = 20.0 |
| [4](trial04/README.md) | 0.0324 | 0.0655 |  | dim = 64, hidden = 64, lr = 0.003, tempInit = 20.0 |
| [5](trial05/README.md) | 0.0340 | 0.0695 |  | dim = 64, hidden = 64, lr = 0.003, tempInit = 10.0 |
| [6](trial06/README.md) | 0.0356 | 0.0713 |  | dim = 32, hidden = 256, lr = 0.001, tempInit = 5.0 |
| [7](trial07/README.md) | 0.0316 | 0.0640 |  | dim = 128, hidden = 128, lr = 0.0003, tempInit = 20.0 |

![scores](trialScores.png)

*Star = the default; red ring = the chosen configuration.*
