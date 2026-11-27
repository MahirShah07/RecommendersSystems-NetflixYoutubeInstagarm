# Run `tuning/instagramGraph/matrixFactorization/trial03/seed9002`

**Instagram accounts (Insta-Graph) · Matrix factorization (Netflix-style) · tuning settings · seed 9002**

## Flowchart of this run and its results

![Flowchart of this run](flowchart.png)

## 1 · Result at a glance

On the **full catalogue** this run puts the true item in the top 10 for **7.8%** of test users (popularity baseline: 0.9%). Against **sampled candidates** the figure is **25.1%** (popularity: 4.0%). The two protocols answer different questions and must not be compared with each other.

| Metric | Sampled (this run) | Full catalogue (this run) | Popularity (sampled / full) | Random expected (sampled / full) |
|---|---|---|---|---|
| HitRate@1 | 0.068 | 0.017 | 0.007 / 0.002 | 0.001 / 0.000 |
| HitRate@10 | 0.251 | 0.078 | 0.041 / 0.009 | 0.010 / 0.001 |
| HitRate@100 | 0.572 | 0.264 | 0.255 / 0.046 | 0.100 / 0.011 |
| NDCG@10 | 0.147 | 0.043 | 0.021 / 0.005 | 0.005 / 0.000 |
| MRR | 0.129 | 0.040 | 0.024 / 0.005 | 0.007 / 0.001 |

## 2 · What was run

- **Data:** 7,625 users, 9,207 items, 141,327 interactions; 119,706 training positives; 2,000 test users; 3.0% of test items are unseen in training.
- **Seed:** `9002` (fixes weight initialisation, negative sampling and data order; the split and the test users are fixed separately).
- **Hyperparameters:** dim = 64, lr = 0.001, l2 = 1e-07
- **Training:** up to 15 epochs, batch 4,096, 4 negatives per positive, early stopping patience 2; ran 15 epochs in 14.0 s; 1,094,080 parameters.
- **Evaluation time:** 0.14 s for 2,000 users under both protocols.

## 4 · Files in this folder

| File | Content |
|---|---|
| `flowchart.png` | The flowchart above |
| `metrics.json` | Every number of this run (both protocols, all cut-offs, cost) |
| `config.json` | Hyperparameters, training and evaluation settings, software versions |
| `epochs.csv` | Loss, AUC and seconds of every epoch |
| `ranks.npz` | The place of the true item for every test user (arrays `sampled`, `full`, and two-stage extras) |
| `run.log` | Plain-text log of the run |
| `figures/` | The figures shown above |

## 5 · Reproduce this run

Same seed, same settings, same data: run `executeRun("instagramGraph", "matrixFactorization", <hyperparameters from config.json>, 9002)` in the notebook. With `deterministicOps = True` and the same software and GPU type the numbers repeat exactly; otherwise they agree to within GPU rounding.
