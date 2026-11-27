# Film ratings (DPIMF) · Two-tower (Instagram-style)

## Flowchart: default vs tuned settings

![flowchart](flowchart.png)

## 1 · Results

| variant | seeds | HitRate@10 full | HitRate@10 sampled | NDCG@10 full | training s |
|---|---|---|---|---|---|
| [tuned](tuned/README.md) | 100 | 0.0768 ± 0.0045 | 0.3414 ± 0.0072 | 0.0384 ± 0.0023 | 70.4 ± 2.1 |
| [default](default/README.md) | 20 | 0.0740 ± 0.0042 | 0.3392 ± 0.0072 | 0.0366 ± 0.0028 | 84.3 ± 2.5 |

## 2 · Chosen hyperparameters (found on a validation split; the test items were never used)

```json
{
 "dim": 128,
 "lr": 0.001,
 "hidden": 256,
 "tempInit": 10.0
}
```

## 3 · Tuned versus default

![tuned vs default](tunedVsDefault.png)

*Distribution of HitRate@10 over seeds for the original settings and the tuned settings.*

## 4 · Sub-folders

- [`tuned/`](tuned/README.md): runs with the tuned settings
- [`default/`](default/README.md): runs with the original settings
