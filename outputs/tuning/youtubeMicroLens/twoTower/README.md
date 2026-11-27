# Tuning · Short videos (MicroLens) · Two-tower (Instagram-style)

![flowchart](flowchart.png)

## Every configuration tried

| configuration | validation NDCG@10 (full) | HitRate@10 (full) | chosen | settings |
|---|---|---|---|---|
| [0](trial00/README.md) | 0.0025 | 0.0052 |  | dim = 64, hidden = 128, lr = 0.001, tempInit = 10.0 |
| [1](trial01/README.md) | 0.0023 | 0.0050 |  | dim = 128, hidden = 256, lr = 0.001, tempInit = 10.0 |
| [2](trial02/README.md) | 0.0020 | 0.0043 |  | dim = 32, hidden = 128, lr = 0.0003, tempInit = 10.0 |
| [3](trial03/README.md) | 0.0022 | 0.0043 |  | dim = 128, hidden = 128, lr = 0.001, tempInit = 20.0 |
| [4](trial04/README.md) | 0.0026 | 0.0055 |  | dim = 64, hidden = 64, lr = 0.003, tempInit = 20.0 |
| [5](trial05/README.md) | 0.0027 | 0.0052 | yes | dim = 64, hidden = 64, lr = 0.003, tempInit = 10.0 |
| [6](trial06/README.md) | 0.0023 | 0.0047 |  | dim = 32, hidden = 256, lr = 0.001, tempInit = 5.0 |
| [7](trial07/README.md) | 0.0020 | 0.0047 |  | dim = 128, hidden = 128, lr = 0.0003, tempInit = 20.0 |

![scores](trialScores.png)

*Star = the default; red ring = the chosen configuration.*
