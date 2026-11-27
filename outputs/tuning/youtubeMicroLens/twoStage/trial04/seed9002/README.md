# Run `tuning/youtubeMicroLens/twoStage/trial04/seed9002`

**Short videos (MicroLens) · Two-stage (YouTube-style) · tuning settings · seed 9002**

## Flowchart of this run and its results

![Flowchart of this run](flowchart.png)

## 1 · Result at a glance

On the **full catalogue** this run puts the true item in the top 10 for **0.5%** of test users (popularity baseline: 0.4%). Against **sampled candidates** the figure is **3.9%** (popularity: 4.0%). The two protocols answer different questions and must not be compared with each other.

| Metric | Sampled (this run) | Full catalogue (this run) | Popularity (sampled / full) | Random expected (sampled / full) |
|---|---|---|---|---|
| HitRate@1 | 0.006 | 0.001 | 0.009 / 0.001 | 0.001 / 0.000 |
| HitRate@10 | 0.038 | 0.005 | 0.040 / 0.004 | 0.010 / 0.001 |
| HitRate@100 | 0.249 | 0.029 | 0.221 / 0.021 | 0.100 / 0.005 |
| NDCG@10 | 0.020 | 0.003 | 0.021 / 0.002 | 0.005 / 0.000 |
| MRR | 0.022 | 0.003 | 0.023 / 0.003 | 0.007 / 0.001 |

Two-stage parts: shortlist recall 0.384 (sampled) / 0.044 (full); stage 1 alone HitRate@10 0.041 / 0.004; stage 2 alone (sampled only) 0.035.

## 2 · What was run

- **Data:** 50,000 users, 19,220 items, 359,708 interactions; 259,708 training positives; 2,000 test users; 1.6% of test items are unseen in training.
- **Seed:** `9002` (fixes weight initialisation, negative sampling and data order; the split and the test users are fixed separately).
- **Hyperparameters:** dim = 32, cgLr = 0.01, cgHidden = 128, cgNorm = True, rkLr = 0.001, rkHidden = [256, 128, 64], shortlist = 200
- **Training:** up to 15 epochs, batch 4,096, 4 negatives per positive, early stopping patience 2; ran 8 epochs in 20.8 s; 4,504,579 parameters.
- **Evaluation time:** 1.49 s for 2,000 users under both protocols.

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

Same seed, same settings, same data: run `executeRun("youtubeMicroLens", "twoStage", <hyperparameters from config.json>, 9002)` in the notebook. With `deterministicOps = True` and the same software and GPU type the numbers repeat exactly; otherwise they agree to within GPU rounding.
