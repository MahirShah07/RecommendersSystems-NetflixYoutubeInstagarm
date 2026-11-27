# Short videos (MicroLens)

## Flowchart: the three models on this dataset

![flowchart](flowchart.png)

## 1 · The dataset

| users | items | interactions | per user | density | test items unseen in training | test users |
|---|---|---|---|---|---|---|
| 50,000 | 19,220 | 359,708 | 7.2 | 0.037% | 1.1% | 2,000 |

## 2 · Models (tuned settings, mean ± SD over seeds)

| model | seeds | HitRate@10 full | NDCG@10 full | HitRate@10 sampled | NDCG@10 sampled |
|---|---|---|---|---|---|
| [MF](matrixFactorization/README.md) | 100 | 0.0100 ± 0.0015 | 0.0051 ± 0.0009 | 0.0588 ± 0.0034 | 0.0337 ± 0.0020 |
| [Two-tower](twoTower/README.md) | 100 | 0.0039 ± 0.0011 | 0.0018 ± 0.0006 | 0.0383 ± 0.0028 | 0.0197 ± 0.0015 |
| [Two-stage](twoStage/README.md) | 100 | 0.0051 ± 0.0013 | 0.0024 ± 0.0007 | 0.0403 ± 0.0030 | 0.0209 ± 0.0014 |

### Baselines (same test users and candidates)

| baseline | HitRate@10 full | HitRate@10 sampled |
|---|---|---|
| Popularity | 0.0045 | 0.0395 |
| Random (exact expectation) | 0.0005 | 0.0100 |

## 3 · Comparison

![comparison](modelComparison.png)

*Distribution of HitRate@10 over seeds for each model, under both evaluation protocols, with the popularity baseline.*
