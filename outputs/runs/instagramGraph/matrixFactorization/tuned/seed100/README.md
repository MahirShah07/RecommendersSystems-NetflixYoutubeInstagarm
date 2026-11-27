# Run `instagramGraph/matrixFactorization/tuned/seed100`

**Instagram accounts (Insta-Graph) · Matrix factorization (Netflix-style) · tuned settings · seed 100**

## Flowchart of this run and its results

![Flowchart of this run](flowchart.png)

## 1 · Result at a glance

On the **full catalogue** this run puts the true item in the top 10 for **9.4%** of test users (popularity baseline: 0.9%). Against **sampled candidates** the figure is **31.0%** (popularity: 4.0%). The two protocols answer different questions and must not be compared with each other.

| Metric | Sampled (this run) | Full catalogue (this run) | Popularity (sampled / full) | Random expected (sampled / full) |
|---|---|---|---|---|
| HitRate@1 | 0.076 | 0.015 | 0.007 / 0.002 | 0.001 / 0.000 |
| HitRate@10 | 0.310 | 0.095 | 0.041 / 0.009 | 0.010 / 0.001 |
| HitRate@100 | 0.631 | 0.322 | 0.255 / 0.046 | 0.100 / 0.011 |
| NDCG@10 | 0.179 | 0.048 | 0.021 / 0.005 | 0.005 / 0.000 |
| MRR | 0.152 | 0.042 | 0.024 / 0.005 | 0.007 / 0.001 |

## 2 · What was run

- **Data:** 7,625 users, 9,207 items, 141,327 interactions; 126,886 training positives; 2,000 test users; 2.2% of test items are unseen in training.
- **Seed:** `100` (fixes weight initialisation, negative sampling and data order; the split and the test users are fixed separately).
- **Hyperparameters:** dim = 128, lr = 0.001, l2 = 1e-07
- **Training:** up to 15 epochs, batch 4,096, 4 negatives per positive, early stopping patience 2; ran 15 epochs in 14.1 s; 2,171,328 parameters.
- **Evaluation time:** 0.10 s for 2,000 users under both protocols.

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

Same seed, same settings, same data: run `executeRun("instagramGraph", "matrixFactorization", <hyperparameters from config.json>, 100)` in the notebook. With `deterministicOps = True` and the same software and GPU type the numbers repeat exactly; otherwise they agree to within GPU rounding.
