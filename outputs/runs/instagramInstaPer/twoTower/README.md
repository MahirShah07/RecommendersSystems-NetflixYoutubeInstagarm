# Instagram posts (InstaPer) · Two-tower (Instagram-style)

## Flowchart: default vs tuned settings

![flowchart](flowchart.png)

## 1 · Results

| variant | seeds | HitRate@10 full | HitRate@10 sampled | NDCG@10 full | training s |
|---|---|---|---|---|---|
| [tuned](tuned/README.md) | 100 | 0.0187 ± 0.0094 | 0.0188 ± 0.0094 | 0.0079 ± 0.0042 | 1.3 ± 0.2 |
| [default](default/README.md) | 20 | 0.0173 ± 0.0075 | 0.0177 ± 0.0077 | 0.0076 ± 0.0031 | 1.6 ± 0.3 |

## 2 · Chosen hyperparameters (found on a validation split; the test items were never used)

```json
{
 "dim": 64,
 "lr": 0.001,
 "hidden": 128,
 "tempInit": 10.0
}
```

## 3 · Tuned versus default

![tuned vs default](tunedVsDefault.png)

*Distribution of HitRate@10 over seeds for the original settings and the tuned settings.*

## 4 · Sub-folders

- [`tuned/`](tuned/README.md): runs with the tuned settings
- [`default/`](default/README.md): runs with the original settings
