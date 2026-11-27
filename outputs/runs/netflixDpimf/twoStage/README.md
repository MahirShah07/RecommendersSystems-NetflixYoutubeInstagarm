# Film ratings (DPIMF) · Two-stage (YouTube-style)

## Flowchart: default vs tuned settings

![flowchart](flowchart.png)

## 1 · Results

| variant | seeds | HitRate@10 full | HitRate@10 sampled | NDCG@10 full | training s |
|---|---|---|---|---|---|
| [tuned](tuned/README.md) | 100 | 0.0784 ± 0.0043 | 0.3196 ± 0.0057 | 0.0384 ± 0.0023 | 188.5 ± 8.8 |
| [default](default/README.md) | 20 | 0.0765 ± 0.0051 | 0.3254 ± 0.0058 | 0.0379 ± 0.0027 | 112.8 ± 14.9 |

## 2 · Chosen hyperparameters (found on a validation split; the test items were never used)

```json
{
 "dim": 128,
 "cgLr": 0.001,
 "cgHidden": 128,
 "cgNorm": true,
 "rkLr": 0.0003,
 "rkHidden": [
  128,
  64
 ],
 "shortlist": 100
}
```

## 3 · Tuned versus default

![tuned vs default](tunedVsDefault.png)

*Distribution of HitRate@10 over seeds for the original settings and the tuned settings.*

## 4 · Sub-folders

- [`tuned/`](tuned/README.md): runs with the tuned settings
- [`default/`](default/README.md): runs with the original settings
