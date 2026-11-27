# Run `tuning/instagramGraph/twoStage/trial03/seed9002`

**Instagram accounts (Insta-Graph) · Two-stage (YouTube-style) · tuning settings · seed 9002**

## Flowchart of this run and its results

![Flowchart of this run](flowchart.png)

## 1 · Result at a glance

On the **full catalogue** this run puts the true item in the top 10 for **2.5%** of test users (popularity baseline: 0.9%). Against **sampled candidates** the figure is **12.8%** (popularity: 4.0%). The two protocols answer different questions and must not be compared with each other.

| Metric | Sampled (this run) | Full catalogue (this run) | Popularity (sampled / full) | Random expected (sampled / full) |
|---|---|---|---|---|
| HitRate@1 | 0.019 | 0.002 | 0.007 / 0.002 | 0.001 / 0.000 |
| HitRate@10 | 0.128 | 0.025 | 0.041 / 0.009 | 0.010 / 0.001 |
| HitRate@100 | 0.340 | 0.107 | 0.255 / 0.046 | 0.100 / 0.011 |
| NDCG@10 | 0.065 | 0.011 | 0.021 / 0.005 | 0.005 / 0.000 |
| MRR | 0.055 | 0.010 | 0.024 / 0.005 | 0.007 / 0.001 |

Two-stage parts: shortlist recall 0.366 (sampled) / 0.129 (full); stage 1 alone HitRate@10 0.080 / 0.018; stage 2 alone (sampled only) 0.136.

## 2 · What was run

- **Data:** 7,625 users, 9,207 items, 141,327 interactions; 119,706 training positives; 2,000 test users; 3.0% of test items are unseen in training.
- **Seed:** `9002` (fixes weight initialisation, negative sampling and data order; the split and the test users are fixed separately).
- **Hyperparameters:** dim = 128, cgLr = 0.001, cgHidden = 128, cgNorm = False, rkLr = 0.001, rkHidden = [128, 64], shortlist = 200
- **Training:** up to 15 epochs, batch 4,096, 4 negatives per positive, early stopping patience 2; ran 18 epochs in 19.1 s; 4,399,617 parameters.
- **Evaluation time:** 1.26 s for 2,000 users under both protocols.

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

Same seed, same settings, same data: run `executeRun("instagramGraph", "twoStage", <hyperparameters from config.json>, 9002)` in the notebook. With `deterministicOps = True` and the same software and GPU type the numbers repeat exactly; otherwise they agree to within GPU rounding.
