# Run `tuning/instagramInstaPer/twoStage/trial00/seed9002`

**Instagram posts (InstaPer) · Two-stage (YouTube-style) · tuning settings · seed 9002**

## Flowchart of this run and its results

![Flowchart of this run](flowchart.png)

## 1 · Result at a glance

On the **full catalogue** this run puts the true item in the top 10 for **0.0%** of test users (popularity baseline: 0.0%). Against **sampled candidates** the figure is **0.0%** (popularity: 0.0%). The two protocols answer different questions and must not be compared with each other.

| Metric | Sampled (this run) | Full catalogue (this run) | Popularity (sampled / full) | Random expected (sampled / full) |
|---|---|---|---|---|
| HitRate@1 | 0.000 | 0.000 | 0.000 / 0.000 | 0.002 / 0.002 |
| HitRate@10 | 0.000 | 0.000 | 0.000 / 0.000 | 0.020 / 0.019 |
| HitRate@100 | 0.137 | 0.137 | 0.000 / 0.000 | 0.198 / 0.194 |
| NDCG@10 | 0.000 | 0.000 | 0.000 / 0.000 | 0.009 / 0.009 |
| MRR | 0.004 | 0.004 | 0.002 / 0.002 | 0.013 / 0.013 |

Two-stage parts: shortlist recall 0.137 (sampled) / 0.137 (full); stage 1 alone HitRate@10 0.016 / 0.016; stage 2 alone (sampled only) 0.000.

## 2 · What was run

- **Data:** 124 users, 518 items, 518 interactions; 270 training positives; 124 test users; 100.0% of test items are unseen in training.
- **Seed:** `9002` (fixes weight initialisation, negative sampling and data order; the split and the test users are fixed separately).
- **Hyperparameters:** dim = 64, cgLr = 0.001, cgHidden = 128, cgNorm = False, rkLr = 0.001, rkHidden = [256, 128, 64], shortlist = 100
- **Training:** up to 15 epochs, batch 4,096, 4 negatives per positive, early stopping patience 2; ran 30 epochs in 4.3 s; 189,441 parameters.
- **Evaluation time:** 0.45 s for 124 users under both protocols.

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

Same seed, same settings, same data: run `executeRun("instagramInstaPer", "twoStage", <hyperparameters from config.json>, 9002)` in the notebook. With `deterministicOps = True` and the same software and GPU type the numbers repeat exactly; otherwise they agree to within GPU rounding.
