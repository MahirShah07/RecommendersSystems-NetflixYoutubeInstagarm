# Film ratings (DPIMF)

## Flowchart: the three models on this dataset

![flowchart](flowchart.png)

## 1 · The dataset

| users | items | interactions | per user | density | test items unseen in training | test users |
|---|---|---|---|---|---|---|
| 20,000 | 9,401 | 1,431,603 | 71.6 | 0.761% | 0.1% | 2,000 |

## 2 · Models (tuned settings, mean ± SD over seeds)

| model | seeds | HitRate@10 full | NDCG@10 full | HitRate@10 sampled | NDCG@10 sampled |
|---|---|---|---|---|---|
| [MF](matrixFactorization/README.md) | 100 | 0.0913 ± 0.0036 | 0.0465 ± 0.0020 | 0.3624 ± 0.0055 | 0.2000 ± 0.0034 |
| [Two-tower](twoTower/README.md) | 100 | 0.0768 ± 0.0045 | 0.0384 ± 0.0023 | 0.3414 ± 0.0072 | 0.1830 ± 0.0038 |
| [Two-stage](twoStage/README.md) | 100 | 0.0784 ± 0.0043 | 0.0384 ± 0.0023 | 0.3196 ± 0.0057 | 0.1743 ± 0.0029 |

### Baselines (same test users and candidates)

| baseline | HitRate@10 full | HitRate@10 sampled |
|---|---|---|
| Popularity | 0.0610 | 0.2175 |
| Random (exact expectation) | 0.0011 | 0.0100 |

## 3 · Comparison

![comparison](modelComparison.png)

*Distribution of HitRate@10 over seeds for each model, under both evaluation protocols, with the popularity baseline.*
