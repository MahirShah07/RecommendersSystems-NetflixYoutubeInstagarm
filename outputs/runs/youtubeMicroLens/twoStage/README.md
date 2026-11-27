# Short videos (MicroLens) · Two-stage (YouTube-style)

## Flowchart: default vs tuned settings

![flowchart](flowchart.png)

## 1 · Results

| variant | seeds | HitRate@10 full | HitRate@10 sampled | NDCG@10 full | training s |
|---|---|---|---|---|---|
| [tuned](tuned/README.md) | 100 | 0.0051 ± 0.0013 | 0.0403 ± 0.0030 | 0.0024 ± 0.0007 | 26.5 ± 0.8 |
| [default](default/README.md) | 20 | 0.0040 ± 0.0008 | 0.0357 ± 0.0021 | 0.0020 ± 0.0004 | 21.5 ± 0.8 |

## 2 · Chosen hyperparameters (found on a validation split; the test items were never used)

```json
{
 "dim": 128,
 "cgLr": 0.003,
 "cgHidden": 128,
 "cgNorm": true,
 "rkLr": 0.001,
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
