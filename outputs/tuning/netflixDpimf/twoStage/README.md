# Tuning · Film ratings (DPIMF) · Two-stage (YouTube-style)

![flowchart](flowchart.png)

## Every configuration tried

| configuration | validation NDCG@10 (full) | HitRate@10 (full) | chosen | settings |
|---|---|---|---|---|
| [0](trial00/README.md) | 0.0345 | 0.0725 |  | cgHidden = 128, cgLr = 0.001, cgNorm = False, dim = 64, rkHidden = [256, 128, 64], rkLr = 0.001, shortlist = 100 |
| [1](trial01/README.md) | 0.0328 | 0.0685 |  | cgHidden = 128, cgLr = 0.003, cgNorm = True, dim = 128, rkHidden = [128, 64], rkLr = 0.001, shortlist = 100 |
| [2](trial02/README.md) | 0.0322 | 0.0668 |  | cgHidden = 128, cgLr = 0.001, cgNorm = False, dim = 64, rkHidden = [128, 64], rkLr = 0.0003, shortlist = 100 |
| [3](trial03/README.md) | 0.0316 | 0.0670 |  | cgHidden = 128, cgLr = 0.001, cgNorm = False, dim = 128, rkHidden = [128, 64], rkLr = 0.001, shortlist = 200 |
| [4](trial04/README.md) | 0.0321 | 0.0680 |  | cgHidden = 128, cgLr = 0.01, cgNorm = True, dim = 32, rkHidden = [256, 128, 64], rkLr = 0.001, shortlist = 200 |
| [5](trial05/README.md) | 0.0323 | 0.0688 |  | cgHidden = 128, cgLr = 0.01, cgNorm = True, dim = 32, rkHidden = [256, 128, 64], rkLr = 0.001, shortlist = 100 |
| [6](trial06/README.md) | 0.0357 | 0.0765 | yes | cgHidden = 128, cgLr = 0.001, cgNorm = True, dim = 128, rkHidden = [128, 64], rkLr = 0.0003, shortlist = 100 |
| [7](trial07/README.md) | 0.0325 | 0.0678 |  | cgHidden = 128, cgLr = 0.003, cgNorm = True, dim = 64, rkHidden = [256, 128, 64], rkLr = 0.0003, shortlist = 200 |

![scores](trialScores.png)

*Star = the default; red ring = the chosen configuration.*
