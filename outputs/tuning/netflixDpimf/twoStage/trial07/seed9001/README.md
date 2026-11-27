# Run `tuning/netflixDpimf/twoStage/trial07/seed9001`

**Film ratings (DPIMF) · Two-stage (YouTube-style) · tuning settings · seed 9001**

## Flowchart of this run and its results

![Flowchart of this run](flowchart.png)

## 1 · Result at a glance

On the **full catalogue** this run puts the true item in the top 10 for **6.6%** of test users (popularity baseline: 6.1%). Against **sampled candidates** the figure is **34.4%** (popularity: 21.8%). The two protocols answer different questions and must not be compared with each other.

| Metric | Sampled (this run) | Full catalogue (this run) | Popularity (sampled / full) | Random expected (sampled / full) |
|---|---|---|---|---|
| HitRate@1 | 0.060 | 0.009 | 0.052 / 0.015 | 0.001 / 0.000 |
| HitRate@10 | 0.344 | 0.066 | 0.217 / 0.061 | 0.010 / 0.001 |
| HitRate@100 | 0.845 | 0.361 | 0.670 / 0.229 | 0.100 / 0.011 |
| NDCG@10 | 0.182 | 0.031 | 0.123 / 0.035 | 0.005 / 0.000 |
| MRR | 0.152 | 0.031 | 0.111 / 0.034 | 0.007 / 0.001 |

Two-stage parts: shortlist recall 0.926 (sampled) / 0.509 (full); stage 1 alone HitRate@10 0.341 / 0.057; stage 2 alone (sampled only) 0.344.

## 2 · What was run

- **Data:** 20,000 users, 9,401 items, 1,431,603 interactions; 1,391,603 training positives; 2,000 test users; 0.1% of test items are unseen in training.
- **Seed:** `9001` (fixes weight initialisation, negative sampling and data order; the split and the test users are fixed separately).
- **Hyperparameters:** dim = 64, cgLr = 0.003, cgHidden = 128, cgNorm = True, rkLr = 0.0003, rkHidden = [256, 128, 64], shortlist = 200
- **Training:** up to 15 epochs, batch 4,096, 4 negatives per positive, early stopping patience 2; ran 14 epochs in 168.2 s; 3,870,595 parameters.
- **Evaluation time:** 1.31 s for 2,000 users under both protocols.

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

Same seed, same settings, same data: run `executeRun("netflixDpimf", "twoStage", <hyperparameters from config.json>, 9001)` in the notebook. With `deterministicOps = True` and the same software and GPU type the numbers repeat exactly; otherwise they agree to within GPU rounding.
