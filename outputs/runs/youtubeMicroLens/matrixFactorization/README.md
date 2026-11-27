# Short videos (MicroLens) · Matrix factorization (Netflix-style)

## Flowchart: default vs tuned settings

![flowchart](flowchart.png)

## 1 · Results

| variant | seeds | HitRate@10 full | HitRate@10 sampled | NDCG@10 full | training s |
|---|---|---|---|---|---|
| [tuned](tuned/README.md) | 100 | 0.0100 ± 0.0015 | 0.0588 ± 0.0034 | 0.0051 ± 0.0009 | 11.0 ± 0.3 |
| [default](default/README.md) | 20 | 0.0102 ± 0.0019 | 0.0592 ± 0.0034 | 0.0051 ± 0.0009 | 21.2 ± 0.5 |

## 2 · Chosen hyperparameters (found on a validation split; the test items were never used)

```json
{
 "dim": 32,
 "lr": 0.003,
 "l2": 0.0
}
```

## 3 · Tuned versus default

![tuned vs default](tunedVsDefault.png)

*Distribution of HitRate@10 over seeds for the original settings and the tuned settings.*

## 4 · Sub-folders

- [`tuned/`](tuned/README.md): runs with the tuned settings
- [`default/`](default/README.md): runs with the original settings
