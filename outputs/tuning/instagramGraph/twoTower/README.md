# Tuning · Instagram accounts (Insta-Graph) · Two-tower (Instagram-style)

![flowchart](flowchart.png)

## Every configuration tried

| configuration | validation NDCG@10 (full) | HitRate@10 (full) | chosen | settings |
|---|---|---|---|---|
| [0](trial00/README.md) | 0.0288 | 0.0580 |  | dim = 64, hidden = 128, lr = 0.001, tempInit = 10.0 |
| [1](trial01/README.md) | 0.0381 | 0.0765 | yes | dim = 128, hidden = 256, lr = 0.001, tempInit = 10.0 |
| [2](trial02/README.md) | 0.0024 | 0.0050 |  | dim = 32, hidden = 128, lr = 0.0003, tempInit = 10.0 |
| [3](trial03/README.md) | 0.0206 | 0.0417 |  | dim = 128, hidden = 128, lr = 0.001, tempInit = 20.0 |
| [4](trial04/README.md) | 0.0127 | 0.0260 |  | dim = 64, hidden = 64, lr = 0.003, tempInit = 20.0 |
| [5](trial05/README.md) | 0.0240 | 0.0503 |  | dim = 64, hidden = 64, lr = 0.003, tempInit = 10.0 |
| [6](trial06/README.md) | 0.0328 | 0.0617 |  | dim = 32, hidden = 256, lr = 0.001, tempInit = 5.0 |
| [7](trial07/README.md) | 0.0021 | 0.0047 |  | dim = 128, hidden = 128, lr = 0.0003, tempInit = 20.0 |

![scores](trialScores.png)

*Star = the default; red ring = the chosen configuration.*
