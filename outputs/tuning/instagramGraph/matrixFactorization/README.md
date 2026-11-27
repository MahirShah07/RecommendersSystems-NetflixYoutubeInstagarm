# Tuning · Instagram accounts (Insta-Graph) · Matrix factorization (Netflix-style)

![flowchart](flowchart.png)

## Every configuration tried

| configuration | validation NDCG@10 (full) | HitRate@10 (full) | chosen | settings |
|---|---|---|---|---|
| [0](trial00/README.md) | 0.0424 | 0.0767 |  | dim = 64, l2 = 0.0, lr = 0.001 |
| [1](trial01/README.md) | 0.0410 | 0.0798 |  | dim = 32, l2 = 0.0, lr = 0.003 |
| [2](trial02/README.md) | 0.0474 | 0.0900 |  | dim = 64, l2 = 1e-07, lr = 0.003 |
| [3](trial03/README.md) | 0.0424 | 0.0767 |  | dim = 64, l2 = 1e-07, lr = 0.001 |
| [4](trial04/README.md) | 0.0496 | 0.0915 | yes | dim = 128, l2 = 1e-07, lr = 0.001 |
| [5](trial05/README.md) | 0.0085 | 0.0168 |  | dim = 32, l2 = 1e-05, lr = 0.001 |
| [6](trial06/README.md) | 0.0052 | 0.0120 |  | dim = 32, l2 = 0.0, lr = 0.0003 |
| [7](trial07/README.md) | 0.0077 | 0.0150 |  | dim = 16, l2 = 1e-05, lr = 0.001 |

![scores](trialScores.png)

*Star = the default; red ring = the chosen configuration.*
