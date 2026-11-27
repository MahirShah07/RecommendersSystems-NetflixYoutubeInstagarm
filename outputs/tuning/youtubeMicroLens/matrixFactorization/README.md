# Tuning · Short videos (MicroLens) · Matrix factorization (Netflix-style)

![flowchart](flowchart.png)

## Every configuration tried

| configuration | validation NDCG@10 (full) | HitRate@10 (full) | chosen | settings |
|---|---|---|---|---|
| [0](trial00/README.md) | 0.0047 | 0.0085 |  | dim = 64, l2 = 0.0, lr = 0.001 |
| [1](trial01/README.md) | 0.0059 | 0.0105 | yes | dim = 32, l2 = 0.0, lr = 0.003 |
| [2](trial02/README.md) | 0.0055 | 0.0105 |  | dim = 64, l2 = 1e-07, lr = 0.003 |
| [3](trial03/README.md) | 0.0049 | 0.0088 |  | dim = 64, l2 = 1e-07, lr = 0.001 |
| [4](trial04/README.md) | 0.0053 | 0.0097 |  | dim = 128, l2 = 1e-07, lr = 0.001 |
| [5](trial05/README.md) | 0.0025 | 0.0047 |  | dim = 32, l2 = 1e-05, lr = 0.001 |
| [6](trial06/README.md) | 0.0038 | 0.0067 |  | dim = 32, l2 = 0.0, lr = 0.0003 |
| [7](trial07/README.md) | 0.0025 | 0.0047 |  | dim = 16, l2 = 1e-05, lr = 0.001 |

![scores](trialScores.png)

*Star = the default; red ring = the chosen configuration.*
