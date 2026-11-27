# Short videos (MicroLens) · Two-tower (Instagram-style)

## Flowchart: default vs tuned settings

![flowchart](flowchart.png)

## 1 · Results

| variant | seeds | HitRate@10 full | HitRate@10 sampled | NDCG@10 full | training s |
|---|---|---|---|---|---|
| [tuned](tuned/README.md) | 100 | 0.0039 ± 0.0011 | 0.0383 ± 0.0028 | 0.0018 ± 0.0006 | 10.8 ± 0.3 |
| [default](default/README.md) | 20 | 0.0040 ± 0.0012 | 0.0356 ± 0.0024 | 0.0020 ± 0.0005 | 11.2 ± 0.4 |

## 2 · Chosen hyperparameters (found on a validation split; the test items were never used)

```json
{
 "dim": 64,
 "lr": 0.003,
 "hidden": 64,
 "tempInit": 10.0
}
```

## 3 · Tuned versus default

![tuned vs default](tunedVsDefault.png)

*Distribution of HitRate@10 over seeds for the original settings and the tuned settings.*

## 4 · Sub-folders

- [`tuned/`](tuned/README.md): runs with the tuned settings
- [`default/`](default/README.md): runs with the original settings
