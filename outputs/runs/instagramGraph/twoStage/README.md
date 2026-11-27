# Instagram accounts (Insta-Graph) · Two-stage (YouTube-style)

## Flowchart: default vs tuned settings

![flowchart](flowchart.png)

## 1 · Results

| variant | seeds | HitRate@10 full | HitRate@10 sampled | NDCG@10 full | training s |
|---|---|---|---|---|---|
| [tuned](tuned/README.md) | 100 | 0.0487 ± 0.0039 | 0.1773 ± 0.0107 | 0.0233 ± 0.0020 | 27.3 ± 1.1 |
| [default](default/README.md) | 20 | 0.0121 ± 0.0058 | 0.0718 ± 0.0219 | 0.0063 ± 0.0028 | 16.4 ± 2.8 |

## 2 · Chosen hyperparameters (found on a validation split; the test items were never used)

```json
{
 "dim": 32,
 "cgLr": 0.01,
 "cgHidden": 128,
 "cgNorm": true,
 "rkLr": 0.001,
 "rkHidden": [
  256,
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
