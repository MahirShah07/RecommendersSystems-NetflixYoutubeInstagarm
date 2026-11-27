# Film ratings (DPIMF) · Matrix factorization (Netflix-style)

## Flowchart: default vs tuned settings

![flowchart](flowchart.png)

## 1 · Results

| variant | seeds | HitRate@10 full | HitRate@10 sampled | NDCG@10 full | training s |
|---|---|---|---|---|---|
| [tuned](tuned/README.md) | 100 | 0.0913 ± 0.0036 | 0.3624 ± 0.0055 | 0.0465 ± 0.0020 | 75.0 ± 2.2 |
| [default](default/README.md) | 20 | 0.0864 ± 0.0049 | 0.3579 ± 0.0066 | 0.0435 ± 0.0024 | 99.6 ± 3.4 |

## 2 · Chosen hyperparameters (found on a validation split; the test items were never used)

```json
{
 "dim": 128,
 "lr": 0.001,
 "l2": 1e-07
}
```

## 3 · Tuned versus default

![tuned vs default](tunedVsDefault.png)

*Distribution of HitRate@10 over seeds for the original settings and the tuned settings.*

## 4 · Sub-folders

- [`tuned/`](tuned/README.md): runs with the tuned settings
- [`default/`](default/README.md): runs with the original settings
