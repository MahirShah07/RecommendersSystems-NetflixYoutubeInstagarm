# Instagram posts (InstaPer)

## Flowchart: the three models on this dataset

![flowchart](flowchart.png)

## 1 · The dataset

| users | items | interactions | per user | density | test items unseen in training | test users |
|---|---|---|---|---|---|---|
| 124 | 518 | 518 | 4.2 | 0.806% | 100.0% | 124 |

## 2 · Models (tuned settings, mean ± SD over seeds)

| model | seeds | HitRate@10 full | NDCG@10 full | HitRate@10 sampled | NDCG@10 sampled |
|---|---|---|---|---|---|
| [MF](matrixFactorization/README.md) | 100 | 0.0093 ± 0.0093 | 0.0039 ± 0.0041 | 0.0097 ± 0.0095 | 0.0041 ± 0.0042 |
| [Two-tower](twoTower/README.md) | 100 | 0.0187 ± 0.0094 | 0.0079 ± 0.0042 | 0.0188 ± 0.0094 | 0.0079 ± 0.0042 |
| [Two-stage](twoStage/README.md) | 100 | 0.0091 ± 0.0091 | 0.0040 ± 0.0042 | 0.0092 ± 0.0091 | 0.0041 ± 0.0043 |

### Baselines (same test users and candidates)

| baseline | HitRate@10 full | HitRate@10 sampled |
|---|---|---|
| Popularity | 0.0000 | 0.0000 |
| Random (exact expectation) | 0.0194 | 0.0198 |

## 3 · Comparison

![comparison](modelComparison.png)

*Distribution of HitRate@10 over seeds for each model, under both evaluation protocols, with the popularity baseline.*
