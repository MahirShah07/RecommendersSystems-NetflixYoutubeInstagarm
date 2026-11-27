# Instagram posts (InstaPer) · Two-stage (YouTube-style)

## Flowchart: default vs tuned settings

![flowchart](flowchart.png)

## 1 · Results

| variant | seeds | HitRate@10 full | HitRate@10 sampled | NDCG@10 full | training s |
|---|---|---|---|---|---|
| [tuned](tuned/README.md) | 100 | 0.0091 ± 0.0091 | 0.0092 ± 0.0091 | 0.0040 ± 0.0042 | 3.9 ± 0.6 |
| [default](default/README.md) | 20 | 0.0016 ± 0.0033 | 0.0016 ± 0.0033 | 0.0006 ± 0.0012 | 4.8 ± 0.9 |

## 2 · Chosen hyperparameters (found on a validation split; the test items were never used)

```json
{
 "dim": 64,
 "cgLr": 0.003,
 "cgHidden": 128,
 "cgNorm": true,
 "rkLr": 0.0003,
 "rkHidden": [
  256,
  128,
  64
 ],
 "shortlist": 200
}
```

## 3 · Tuned versus default

![tuned vs default](tunedVsDefault.png)

*Distribution of HitRate@10 over seeds for the original settings and the tuned settings.*

## 4 · Sub-folders

- [`tuned/`](tuned/README.md): runs with the tuned settings
- [`default/`](default/README.md): runs with the original settings
