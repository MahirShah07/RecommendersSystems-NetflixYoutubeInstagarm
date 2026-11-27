# Hyperparameter tuning

![flowchart](flowchart.png)

| dataset | model | chosen | val NDCG@10 | default |
|---|---|---|---|---|
| DPIMF | MF | 4 | 0.0417 | 0.0402 |
| DPIMF | Two-tower | 1 | 0.0369 | 0.0345 |
| DPIMF | Two-stage | 6 | 0.0357 | 0.0345 |
| InstaPer | MF | 6 | 0.0094 | 0.0012 |
| InstaPer | Two-tower | 0 | 0.0136 | 0.0136 |
| InstaPer | Two-stage | 7 | 0.0107 | 0.0000 |
| Insta-Graph | MF | 4 | 0.0496 | 0.0424 |
| Insta-Graph | Two-tower | 1 | 0.0381 | 0.0288 |
| Insta-Graph | Two-stage | 5 | 0.0239 | 0.0065 |
| MicroLens | MF | 1 | 0.0059 | 0.0047 |
| MicroLens | Two-tower | 5 | 0.0027 | 0.0025 |
| MicroLens | Two-stage | 1 | 0.0034 | 0.0028 |

Tuning never looks at a test item. One folder per tuning run: `tuning/<dataset>/<model>/trialNN/seedNNNN/`.
