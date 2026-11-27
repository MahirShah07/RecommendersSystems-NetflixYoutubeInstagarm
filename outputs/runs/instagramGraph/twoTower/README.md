# Instagram accounts (Insta-Graph) · Two-tower (Instagram-style)

## Flowchart: default vs tuned settings

![flowchart](flowchart.png)

## 1 · Results

| variant | seeds | HitRate@10 full | HitRate@10 sampled | NDCG@10 full | training s |
|---|---|---|---|---|---|
| [tuned](tuned/README.md) | 100 | 0.0797 ± 0.0071 | 0.3008 ± 0.0140 | 0.0393 ± 0.0038 | 20.2 ± 2.0 |
| [default](default/README.md) | 20 | 0.0614 ± 0.0054 | 0.2571 ± 0.0098 | 0.0305 ± 0.0029 | 20.7 ± 1.1 |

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
