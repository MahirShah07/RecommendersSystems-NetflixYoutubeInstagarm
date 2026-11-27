# Run `tuning/youtubeMicroLens/twoStage/trial06/seed9001`

**Short videos (MicroLens) · Two-stage (YouTube-style) · tuning settings · seed 9001**

## Flowchart of this run and its results

![Flowchart of this run](flowchart.png)

## 1 · Result at a glance

On the **full catalogue** this run puts the true item in the top 10 for **0.2%** of test users (popularity baseline: 0.4%). Against **sampled candidates** the figure is **4.0%** (popularity: 4.0%). The two protocols answer different questions and must not be compared with each other.

| Metric | Sampled (this run) | Full catalogue (this run) | Popularity (sampled / full) | Random expected (sampled / full) |
|---|---|---|---|---|
| HitRate@1 | 0.008 | 0.001 | 0.009 / 0.001 | 0.001 / 0.000 |
| HitRate@10 | 0.041 | 0.003 | 0.040 / 0.004 | 0.010 / 0.001 |
| HitRate@100 | 0.201 | 0.016 | 0.221 / 0.021 | 0.100 / 0.005 |
| NDCG@10 | 0.021 | 0.001 | 0.021 / 0.002 | 0.005 / 0.000 |
| MRR | 0.021 | 0.002 | 0.023 / 0.003 | 0.007 / 0.001 |

Two-stage parts: shortlist recall 0.201 (sampled) / 0.016 (full); stage 1 alone HitRate@10 0.029 / 0.003; stage 2 alone (sampled only) 0.039.

## 2 · What was run

- **Data:** 50,000 users, 19,220 items, 359,708 interactions; 259,708 training positives; 2,000 test users; 1.6% of test items are unseen in training.
- **Seed:** `9001` (fixes weight initialisation, negative sampling and data order; the split and the test users are fixed separately).
- **Hyperparameters:** dim = 128, cgLr = 0.001, cgHidden = 128, cgNorm = True, rkLr = 0.0003, rkHidden = [128, 64], shortlist = 100
- **Training:** up to 15 epochs, batch 4,096, 4 negatives per positive, early stopping patience 2; ran 15 epochs in 39.0 s; 17,810,947 parameters.
- **Evaluation time:** 1.44 s for 2,000 users under both protocols.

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

Same seed, same settings, same data: run `executeRun("youtubeMicroLens", "twoStage", <hyperparameters from config.json>, 9001)` in the notebook. With `deterministicOps = True` and the same software and GPU type the numbers repeat exactly; otherwise they agree to within GPU rounding.
