# Instagram accounts (Insta-Graph) · Matrix factorization (Netflix-style)

## Flowchart: default vs tuned settings

![flowchart](flowchart.png)

## 1 · Results

| variant | seeds | HitRate@10 full | HitRate@10 sampled | NDCG@10 full | training s |
|---|---|---|---|---|---|
| [tuned](tuned/README.md) | 100 | 0.0968 ± 0.0045 | 0.3092 ± 0.0056 | 0.0489 ± 0.0027 | 14.5 ± 0.4 |
| [default](default/README.md) | 20 | 0.0769 ± 0.0047 | 0.2672 ± 0.0062 | 0.0389 ± 0.0021 | 14.0 ± 0.4 |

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
