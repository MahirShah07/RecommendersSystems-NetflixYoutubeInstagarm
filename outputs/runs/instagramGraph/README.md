# Instagram accounts (Insta-Graph)

## Flowchart: the three models on this dataset

![flowchart](flowchart.png)

## 1 · The dataset

| users | items | interactions | per user | density | test items unseen in training | test users |
|---|---|---|---|---|---|---|
| 7,625 | 9,207 | 141,327 | 18.5 | 0.201% | 2.2% | 2,000 |

## 2 · Models (tuned settings, mean ± SD over seeds)

| model | seeds | HitRate@10 full | NDCG@10 full | HitRate@10 sampled | NDCG@10 sampled |
|---|---|---|---|---|---|
| [MF](matrixFactorization/README.md) | 100 | 0.0968 ± 0.0045 | 0.0489 ± 0.0027 | 0.3092 ± 0.0056 | 0.1811 ± 0.0036 |
| [Two-tower](twoTower/README.md) | 100 | 0.0797 ± 0.0071 | 0.0393 ± 0.0038 | 0.3008 ± 0.0140 | 0.1684 ± 0.0088 |
| [Two-stage](twoStage/README.md) | 100 | 0.0487 ± 0.0039 | 0.0233 ± 0.0020 | 0.1773 ± 0.0107 | 0.0881 ± 0.0057 |

### Baselines (same test users and candidates)

| baseline | HitRate@10 full | HitRate@10 sampled |
|---|---|---|
| Popularity | 0.0095 | 0.0405 |
| Random (exact expectation) | 0.0011 | 0.0100 |

## 3 · Comparison

![comparison](modelComparison.png)

*Distribution of HitRate@10 over seeds for each model, under both evaluation protocols, with the popularity baseline.*
