# Tuning · Instagram posts (InstaPer) · Two-tower (Instagram-style)

![flowchart](flowchart.png)

## Every configuration tried

| configuration | validation NDCG@10 (full) | HitRate@10 (full) | chosen | settings |
|---|---|---|---|---|
| [0](trial00/README.md) | 0.0136 | 0.0323 | yes | dim = 64, hidden = 128, lr = 0.001, tempInit = 10.0 |
| [1](trial01/README.md) | 0.0079 | 0.0202 |  | dim = 128, hidden = 256, lr = 0.001, tempInit = 10.0 |
| [2](trial02/README.md) | 0.0012 | 0.0040 |  | dim = 32, hidden = 128, lr = 0.0003, tempInit = 10.0 |
| [3](trial03/README.md) | 0.0078 | 0.0202 |  | dim = 128, hidden = 128, lr = 0.001, tempInit = 20.0 |
| [4](trial04/README.md) | 0.0033 | 0.0081 |  | dim = 64, hidden = 64, lr = 0.003, tempInit = 20.0 |
| [5](trial05/README.md) | 0.0024 | 0.0081 |  | dim = 64, hidden = 64, lr = 0.003, tempInit = 10.0 |
| [6](trial06/README.md) | 0.0098 | 0.0242 |  | dim = 32, hidden = 256, lr = 0.001, tempInit = 5.0 |
| [7](trial07/README.md) | 0.0053 | 0.0121 |  | dim = 128, hidden = 128, lr = 0.0003, tempInit = 20.0 |

![scores](trialScores.png)

*Star = the default; red ring = the chosen configuration.*
