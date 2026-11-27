# Seeds and run counts: why each number was chosen

## The seeds
| Seeds | Used for | Why these numbers |
|---|---|---|
| **1, 2, 3, ... , 100** (exactly 100) | final runs: every model on every dataset with the tuned settings | Consecutive integers written down **before any result existed**. Nothing can be cherry-picked because no seed was skipped, replaced or removed. The values carry no meaning. |
| **1 - 20** (the first 20 of the same list) | the same models with the original untuned settings | Re-using the same seeds lets tuned and default runs be compared **pair by pair**. |
| **9001, 9002** | hyperparameter tuning on the validation split | Far above 100, so tuning can never touch a seed used for the final results. |
| **0** | timing pilot and reproducibility check | Outside 1-100; never part of a result. |
| **42** | which test users are scored and their sampled candidates; link order of the Instagram graph | A common convention; the value is arbitrary. Fixed for every run, so the spread across training seeds is *training* randomness only. |
| **7** | which 20,000 DPIMF users are kept | Arbitrary, fixed once. |

The full list with a sentence per seed is in `seedRegister.csv`. The exact list of final seeds is also written literally in cell 2.

## Why 100 final runs
The review asked for at least 3-5 seeds. The table below shows how much more 100 buys. With *n* paired seeds, the chance (power) of detecting a difference of a given size (in standard deviations of the paired differences) is:

| seeds | CI half-width (in SDs of one run) | power, effect 0.3 SD | power, effect 0.3 SD (Holm, 3 comparisons) | power, effect 0.5 SD | power, effect 0.65 SD |
|---|---|---|---|---|---|
| 3 | 2.484 | 0.06 | 0.02 | 0.08 | 0.11 |
| 5 | 1.242 | 0.08 | 0.03 | 0.14 | 0.2 |
| 10 | 0.715 | 0.14 | 0.06 | 0.29 | 0.45 |
| 20 | 0.468 | 0.25 | 0.12 | 0.56 | 0.79 |
| 50 | 0.284 | 0.55 | 0.37 | 0.93 | 0.99 |
| 100 | 0.198 | 0.84 | 0.71 | 1.0 | 1.0 |

- With 3-5 seeds even a difference of 0.5 SD is detected only about 8-14 times in 100; with **100 seeds a difference of 0.3 SD is detected about 84 times in 100** (and still 71 after the Holm correction for three model pairs).
- The 95% interval of a mean over 100 seeds is only **0.20 SD** wide on each side, against 1.24 SD with 5 seeds.
- Cell 15 measures directly how many seeds are needed before the model ordering stops changing, so the choice can be checked against the data.
- It is also a round number that is cheap to state, check and repeat.

## Why 20 default-settings runs
A tuning effect is usually larger than a difference between models. 20 paired seeds detect an effect of 0.65 SD with about 79% power, which is enough to show whether tuning helped; running all 100 again would double the cost for little added insight.

## Why 2 tuning seeds and 8 trials
Averaging 2 seeds per configuration halves the noise in the choice of the winner at twice the cost; more seeds would multiply a cost that is already the second largest. With 8 random configurations (the default is always one of them) the chance that at least one lies in the best 10% of the search space is 57%, and in the best 25% it is 90%.

## Why the split and the test users are fixed
The data split, the test users and their sampled candidates are identical in every run. Only the seed changes weight initialisation, the random negative examples and the data order. Differences between seeds are therefore pure training randomness, which is exactly what a reader needs to judge whether one model really beats another.

## Exact reproduction
Every run calls `random.seed`, `numpy.random.seed` and `tf.keras.utils.set_random_seed` with its own seed and (with `deterministicOps = True`) uses deterministic GPU kernels, so a run does not depend on the order in which runs were executed. On the same software and GPU type the numbers should repeat exactly; cell 10 checks this on your machine.
