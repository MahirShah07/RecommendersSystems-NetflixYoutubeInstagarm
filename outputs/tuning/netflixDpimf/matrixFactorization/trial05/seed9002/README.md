# Run `tuning/netflixDpimf/matrixFactorization/trial05/seed9002`

**Film ratings (DPIMF) · Matrix factorization (Netflix-style) · tuning settings · seed 9002**

## Flowchart of this run and its results

![Flowchart of this run](flowchart.png)

## 1 · Result at a glance

On the **full catalogue** this run puts the true item in the top 10 for **5.9%** of test users (popularity baseline: 6.1%). Against **sampled candidates** the figure is **22.1%** (popularity: 21.8%). The two protocols answer different questions and must not be compared with each other.

| Metric | Sampled (this run) | Full catalogue (this run) | Popularity (sampled / full) | Random expected (sampled / full) |
|---|---|---|---|---|
| HitRate@1 | 0.047 | 0.009 | 0.052 / 0.015 | 0.001 / 0.000 |
| HitRate@10 | 0.221 | 0.059 | 0.217 / 0.061 | 0.010 / 0.001 |
| HitRate@100 | 0.689 | 0.235 | 0.670 / 0.229 | 0.100 / 0.011 |
| NDCG@10 | 0.124 | 0.029 | 0.123 / 0.035 | 0.005 / 0.000 |
| MRR | 0.112 | 0.027 | 0.111 / 0.034 | 0.007 / 0.001 |

## 2 · What was run

- **Data:** 20,000 users, 9,401 items, 1,431,603 interactions; 1,391,603 training positives; 2,000 test users; 0.1% of test items are unseen in training.
- **Seed:** `9002` (fixes weight initialisation, negative sampling and data order; the split and the test users are fixed separately).
- **Hyperparameters:** dim = 32, lr = 0.001, l2 = 1e-05
- **Training:** up to 15 epochs, batch 4,096, 4 negatives per positive, early stopping patience 2; ran 15 epochs in 133.0 s; 970,233 parameters.
- **Evaluation time:** 0.15 s for 2,000 users under both protocols.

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

Same seed, same settings, same data: run `executeRun("netflixDpimf", "matrixFactorization", <hyperparameters from config.json>, 9002)` in the notebook. With `deterministicOps = True` and the same software and GPU type the numbers repeat exactly; otherwise they agree to within GPU rounding.
