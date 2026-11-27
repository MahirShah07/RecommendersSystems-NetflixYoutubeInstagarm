# Tuning · Instagram accounts (Insta-Graph) · Two-stage (YouTube-style)

![flowchart](flowchart.png)

## Every configuration tried

| configuration | validation NDCG@10 (full) | HitRate@10 (full) | chosen | settings |
|---|---|---|---|---|
| [0](trial00/README.md) | 0.0065 | 0.0112 |  | cgHidden = 128, cgLr = 0.001, cgNorm = False, dim = 64, rkHidden = [256, 128, 64], rkLr = 0.001, shortlist = 100 |
| [1](trial01/README.md) | 0.0189 | 0.0375 |  | cgHidden = 128, cgLr = 0.003, cgNorm = True, dim = 128, rkHidden = [128, 64], rkLr = 0.001, shortlist = 100 |
| [2](trial02/README.md) | 0.0063 | 0.0107 |  | cgHidden = 128, cgLr = 0.001, cgNorm = False, dim = 64, rkHidden = [128, 64], rkLr = 0.0003, shortlist = 100 |
| [3](trial03/README.md) | 0.0119 | 0.0243 |  | cgHidden = 128, cgLr = 0.001, cgNorm = False, dim = 128, rkHidden = [128, 64], rkLr = 0.001, shortlist = 200 |
| [4](trial04/README.md) | 0.0209 | 0.0427 |  | cgHidden = 128, cgLr = 0.01, cgNorm = True, dim = 32, rkHidden = [256, 128, 64], rkLr = 0.001, shortlist = 200 |
| [5](trial05/README.md) | 0.0239 | 0.0490 | yes | cgHidden = 128, cgLr = 0.01, cgNorm = True, dim = 32, rkHidden = [256, 128, 64], rkLr = 0.001, shortlist = 100 |
| [6](trial06/README.md) | 0.0096 | 0.0185 |  | cgHidden = 128, cgLr = 0.001, cgNorm = True, dim = 128, rkHidden = [128, 64], rkLr = 0.0003, shortlist = 100 |
| [7](trial07/README.md) | 0.0123 | 0.0272 |  | cgHidden = 128, cgLr = 0.003, cgNorm = True, dim = 64, rkHidden = [256, 128, 64], rkLr = 0.0003, shortlist = 200 |

![scores](trialScores.png)

*Star = the default; red ring = the chosen configuration.*
