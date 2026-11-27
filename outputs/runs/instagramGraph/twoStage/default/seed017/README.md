# Run `instagramGraph/twoStage/default/seed017`

**Instagram accounts (Insta-Graph) · Two-stage (YouTube-style) · default settings · seed 17**

## Flowchart of this run and its results

![Flowchart of this run](flowchart.png)

## 1 · Result at a glance

On the **full catalogue** this run puts the true item in the top 10 for **1.9%** of test users (popularity baseline: 0.9%). Against **sampled candidates** the figure is **11.4%** (popularity: 4.0%). The two protocols answer different questions and must not be compared with each other.

| Metric | Sampled (this run) | Full catalogue (this run) | Popularity (sampled / full) | Random expected (sampled / full) |
|---|---|---|---|---|
| HitRate@1 | 0.014 | 0.002 | 0.007 / 0.002 | 0.001 / 0.000 |
| HitRate@10 | 0.114 | 0.019 | 0.041 / 0.009 | 0.010 / 0.001 |
| HitRate@100 | 0.251 | 0.085 | 0.255 / 0.046 | 0.100 / 0.011 |
| NDCG@10 | 0.056 | 0.009 | 0.021 / 0.005 | 0.005 / 0.000 |
| MRR | 0.045 | 0.009 | 0.024 / 0.005 | 0.007 / 0.001 |

Two-stage parts: shortlist recall 0.251 (sampled) / 0.085 (full); stage 1 alone HitRate@10 0.075 / 0.015; stage 2 alone (sampled only) 0.126.

## 2 · What was run

- **Data:** 7,625 users, 9,207 items, 141,327 interactions; 126,886 training positives; 2,000 test users; 2.2% of test items are unseen in training.
- **Seed:** `17` (fixes weight initialisation, negative sampling and data order; the split and the test users are fixed separately).
- **Hyperparameters:** dim = 64, cgLr = 0.001, cgHidden = 128, cgNorm = False, rkLr = 0.001, rkHidden = [256, 128, 64], shortlist = 100
- **Training:** up to 15 epochs, batch 4,096, 4 negatives per positive, early stopping patience 2; ran 19 epochs in 21.0 s; 2,261,761 parameters.
- **Evaluation time:** 1.06 s for 2,000 users under both protocols.

## 3 · Figures of this run

### Training and validation loss

![Training and validation loss](figures/lossCurves.png)

*How to read it:* Both curves should fall at first. When the validation curve turns upward the model has started to over-fit; the dotted line marks the best epoch, whose weights are kept.

### Training and validation AUC

![Training and validation AUC](figures/aucCurves.png)

*How to read it:* AUC measures how well the model separates real interactions from sampled negatives (0.5 = coin flip, 1 = perfect). A growing gap between the two curves means over-fitting.

### Seconds per epoch

![Seconds per epoch](figures/epochTime.png)

*How to read it:* Shows where the training time went. The first epoch of every network is slower because TensorFlow compiles the model.

### HitRate@K under both protocols

![HitRate@K under both protocols](figures/hitRateAtK.png)

*How to read it:* Share of test users whose true item is inside the top K of the list. The dashed line is what recommending popular items achieves; the dotted line is pure luck.

### NDCG@K under both protocols

![NDCG@K under both protocols](figures/ndcgAtK.png)

*How to read it:* Like HitRate@K but a higher place in the list earns more credit.

### Where the true item lands

![Where the true item lands](figures/rankCdf.png)

*How to read it:* For each place on the horizontal axis, the share of users whose true item is at or above it. Further left and higher is better; the dotted line is random ranking.

### Histogram of the true item's place

![Histogram of the true item's place](figures/rankHistogram.png)

*How to read it:* The same information as a histogram. A pile-up at the right means the true item is usually ranked very low.

### Metrics against the baselines

![Metrics against the baselines](figures/metricsVsBaselines.png)

*How to read it:* HitRate@10, NDCG@10 and MRR of this run next to popularity and random ranking, for both protocols.

### Inside the two-stage pipeline

![Inside the two-stage pipeline](figures/twoStageAnatomy.png)

*How to read it:* Stage 1 alone, the share of true items stage 1 let through, stage 2 alone, and the full pipeline.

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

Same seed, same settings, same data: run `executeRun("instagramGraph", "twoStage", <hyperparameters from config.json>, 17)` in the notebook. With `deterministicOps = True` and the same software and GPU type the numbers repeat exactly; otherwise they agree to within GPU rounding.
