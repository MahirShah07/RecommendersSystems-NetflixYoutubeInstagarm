# Combined results of the whole study

## Flowchart of the whole study

![study flowchart](studyFlowchart.png)

## Flowchart of ALL runs and their results

![all runs](allRunsFlowchart.png)

Every box on the right stands for a folder of seeds: `../runs/<dataset>/<model>/tuned/seedNNN/` (one complete run per folder, each with its own README, flowchart, figures and logs).

## 1 · Main result (mean ± standard deviation over seeds)

| dataset | model | seeds | hitRate10Full | ndcg10Full | mrrFull | hitRate10Sampled | ndcg10Sampled | mrrSampled |
|---|---|---|---|---|---|---|---|---|
| DPIMF | MF | 100 | 0.0913 ± 0.0036 | 0.0465 ± 0.0020 | 0.0439 ± 0.0019 | 0.3624 ± 0.0055 | 0.2000 ± 0.0034 | 0.1703 ± 0.0032 |
| DPIMF | Two-tower | 100 | 0.0768 ± 0.0045 | 0.0384 ± 0.0023 | 0.0375 ± 0.0020 | 0.3414 ± 0.0072 | 0.1830 ± 0.0038 | 0.1551 ± 0.0034 |
| DPIMF | Two-stage | 100 | 0.0784 ± 0.0043 | 0.0384 ± 0.0023 | 0.0350 ± 0.0018 | 0.3196 ± 0.0057 | 0.1743 ± 0.0029 | 0.1492 ± 0.0029 |
| DPIMF | Popularity (baseline) | - | 0.0610 | 0.0346 | 0.0335 | 0.2175 | 0.1227 | 0.1110 |
| DPIMF | Random (baseline) | - | 0.0011 | 0.0005 | 0.0010 | 0.0100 | 0.0045 | 0.0075 |
| InstaPer | MF | 100 | 0.0093 ± 0.0093 | 0.0039 ± 0.0041 | 0.0094 ± 0.0028 | 0.0097 ± 0.0095 | 0.0041 ± 0.0042 | 0.0095 ± 0.0029 |
| InstaPer | Two-tower | 100 | 0.0187 ± 0.0094 | 0.0079 ± 0.0042 | 0.0119 ± 0.0032 | 0.0188 ± 0.0094 | 0.0079 ± 0.0042 | 0.0120 ± 0.0032 |
| InstaPer | Two-stage | 100 | 0.0091 ± 0.0091 | 0.0040 ± 0.0042 | 0.0083 ± 0.0033 | 0.0092 ± 0.0091 | 0.0041 ± 0.0043 | 0.0085 ± 0.0034 |
| InstaPer | Popularity (baseline) | - | 0.0000 | 0.0000 | 0.0019 | 0.0000 | 0.0000 | 0.0020 |
| InstaPer | Random (baseline) | - | 0.0194 | 0.0088 | 0.0133 | 0.0198 | 0.0090 | 0.0134 |
| Insta-Graph | MF | 100 | 0.0968 ± 0.0045 | 0.0489 ± 0.0027 | 0.0434 ± 0.0024 | 0.3092 ± 0.0056 | 0.1811 ± 0.0036 | 0.1554 ± 0.0035 |
| Insta-Graph | Two-tower | 100 | 0.0797 ± 0.0071 | 0.0393 ± 0.0038 | 0.0364 ± 0.0031 | 0.3008 ± 0.0140 | 0.1684 ± 0.0088 | 0.1431 ± 0.0076 |
| Insta-Graph | Two-stage | 100 | 0.0487 ± 0.0039 | 0.0233 ± 0.0020 | 0.0216 ± 0.0017 | 0.1773 ± 0.0107 | 0.0881 ± 0.0057 | 0.0771 ± 0.0043 |
| Insta-Graph | Popularity (baseline) | - | 0.0095 | 0.0051 | 0.0055 | 0.0405 | 0.0209 | 0.0236 |
| Insta-Graph | Random (baseline) | - | 0.0011 | 0.0005 | 0.0011 | 0.0100 | 0.0045 | 0.0075 |
| MicroLens | MF | 100 | 0.0100 ± 0.0015 | 0.0051 ± 0.0009 | 0.0051 ± 0.0007 | 0.0588 ± 0.0034 | 0.0337 ± 0.0020 | 0.0342 ± 0.0017 |
| MicroLens | Two-tower | 100 | 0.0039 ± 0.0011 | 0.0018 ± 0.0006 | 0.0023 ± 0.0005 | 0.0383 ± 0.0028 | 0.0197 ± 0.0015 | 0.0221 ± 0.0013 |
| MicroLens | Two-stage | 100 | 0.0051 ± 0.0013 | 0.0024 ± 0.0007 | 0.0024 ± 0.0006 | 0.0403 ± 0.0030 | 0.0209 ± 0.0014 | 0.0210 ± 0.0012 |
| MicroLens | Popularity (baseline) | - | 0.0045 | 0.0025 | 0.0029 | 0.0395 | 0.0205 | 0.0226 |
| MicroLens | Random (baseline) | - | 0.0005 | 0.0002 | 0.0005 | 0.0100 | 0.0045 | 0.0075 |

Verification: **1420 of 1420** saved run folders are complete (see `verificationReport.csv`).

## 2 · Seeds

The 100 final seeds are fixed: **1, 2, 3, … , 100**. Details and reasons: [`seedJustification.md`](seedJustification.md); the full list with one sentence per seed: [`seedRegister.csv`](seedRegister.csv).

## 3 · Settings used

| setting | value |
|---|---|
| maxEpochs | 15 |
| batchSize | 4096 |
| trainNegatives | 4 |
| valSplit | 0.1 |
| useEarlyStopping | True |
| earlyStopPatience | 2 |
| evalUsers | 2000 |
| evalNegatives | 999 |
| evalSeed | 42 |
| evalKs | [1, 5, 10, 20, 50, 100] |
| sampleSeed | 7 |
| minUserInteractions | 3 |
| deterministicOps | True |
| finalSeeds | 1 … 100 (100 fixed seeds) |
| defaultSettingsSeeds | 1 … 20 |
| tuningSeeds | [9001, 9002] |
| tuneTrials | 8 |
| datasetCaps | {'netflixDpimf': {'maxUsers': 20000}} |

## 4 · Figures for the paper (each is saved as PNG and as vector PDF in `figures/`)

### figAccuracyVsCostMeanSd

![figAccuracyVsCostMeanSd](figures/figAccuracyVsCostMeanSd.png)

*Accuracy against training time with spread in both directions.*

### figColdStartItems

![figColdStartItems](figures/figColdStartItems.png)

*Share of test items that never appear in training; no ID-based model can rank them.*

### figCostMeanSd

![figCostMeanSd](figures/figCostMeanSd.png)

*Training time and parameter count, mean ± SD over seeds.*

### figDatasetScale

![figDatasetScale](figures/figDatasetScale.png)

*Users, items and interactions of the four datasets (log scale).*

### figDatasetSparsity

![figDatasetSparsity](figures/figDatasetSparsity.png)

*How sparse each dataset is: matrix density and interactions per user.*

### figDistributionHr10

![figDistributionHr10](figures/figDistributionHr10.png)

*Violin plots with every run: HitRate@10 for both protocols and all datasets, with baselines.*

### figDistributionNdcg10

![figDistributionNdcg10](figures/figDistributionNdcg10.png)

*Violin plots with every run: NDCG@10 for both protocols and all datasets, with baselines.*

### figEpochsBeforeStopping

![figEpochsBeforeStopping](figures/figEpochsBeforeStopping.png)

*Number of epochs run before early stopping, per model and dataset.*

### figHitrateAtKBothProtocols

![figHitrateAtKBothProtocols](figures/figHitrateAtKBothProtocols.png)

*HitRate@K (mean ± SD over seeds) under both protocols.*

### figInteractionsPerUser

![figInteractionsPerUser](figures/figInteractionsPerUser.png)

*Distribution of interactions per user (log-log): most users have few interactions.*

### figItemLongTail

![figItemLongTail](figures/figItemLongTail.png)

*Item popularity: a few items collect most interactions (rank-frequency and cumulative share).*

### figModelOrderingStability

![figModelOrderingStability](figures/figModelOrderingStability.png)

*Chance that a subset of k seeds already gives the same model ordering as all 100 seeds.*

### figPairwiseSeedDifferences

![figPairwiseSeedDifferences](figures/figPairwiseSeedDifferences.png)

*Differences between models across seeds with 95% intervals; filled = clear difference after Holm correction.*

### figRunningMeanHr10Full

![figRunningMeanHr10Full](figures/figRunningMeanHr10Full.png)

*How the average HitRate@10 settles as more seeds are added.*

### figSampledVsFull

![figSampledVsFull](figures/figSampledVsFull.png)

*Sampled versus full-catalogue evaluation: scores, and every run as a point.*

### figTrainLossMeanSd

![figTrainLossMeanSd](figures/figTrainLossMeanSd.png)

*Training loss per epoch, mean ± SD over all seeds.*

### figTunedVsDefault

![figTunedVsDefault](figures/figTunedVsDefault.png)

*Original settings against tuned settings on the same seeds.*

### figTuningSearch

![figTuningSearch](figures/figTuningSearch.png)

*Validation score of every hyperparameter configuration tried.*

### figTwoStageAnatomyBothProtocols

![figTwoStageAnatomyBothProtocols](figures/figTwoStageAnatomyBothProtocols.png)

*Inside the two-stage pipeline over all seeds: stage 1, shortlist recall, stage 2, full pipeline.*

### figValAucMeanSd

![figValAucMeanSd](figures/figValAucMeanSd.png)

*Validation AUC per epoch, mean ± SD over all seeds.*

### figValLossMeanSd

![figValLossMeanSd](figures/figValLossMeanSd.png)

*Validation loss per epoch, mean ± SD over all seeds.*

### figVarianceSeedsVsTestUsers

![figVarianceSeedsVsTestUsers](figures/figVarianceSeedsVsTestUsers.png)

*Two kinds of uncertainty side by side: spread across training seeds versus the error from choosing test users.*

## 5 · Tables and data files

| file | content |
|---|---|
| allRuns.csv | one row per final run: every metric under both protocols, cost, configuration |
| allEpochs.csv | loss, AUC and seconds of every epoch of every run |
| allTuningTrials.csv | every tuning run (validation scores) |
| bestConfigs.json | the hyperparameters chosen for each dataset and model |
| baselines.csv | popularity and random baselines, both protocols |
| datasetStats.csv | dataset statistics |
| seedRegister.csv | every seed with the reason for its number |
| seedJustification.md | why 100 seeds, why these numbers, power calculations |
| summaryMeanSd.csv | main table: mean ± SD over seeds |
| pairwiseSeedTests.csv | paired tests between models across seeds (Holm-corrected) |
| varianceSeedsVsUsers.csv | seed spread versus test-user error |
| orderingStability.csv | how many seeds are needed for a stable model ordering |
| protocolAgreement.csv | does sampled evaluation order the models like full evaluation? |
| tunedVsDefault.csv | effect of tuning on the same seeds |
| twoStageAnatomy.csv | stage-by-stage numbers of the two-stage pipeline |
| reproducibilityCheck.csv | same seed twice gives the same numbers? |
| verificationReport.csv | PASS/FAIL check that every run folder is complete |
| tableMultiSeed.tex | LaTeX table of the main result for the paper |

## 6 · Folder map

```
outputs/
├── README.md                      (start here)
├── combined/                      (this folder: tables, figures, flowcharts, seeds)
├── runs/<dataset>/<model>/<variant>/seedNNN/   (ONE FOLDER PER RUN: README, flowchart, 9 figures, metrics, ranks, log)
├── tuning/<dataset>/<model>/trialNN/seedNNNN/  (one folder per tuning run, validation split only)
└── cache/                         (cleaned datasets, safe to delete)
```

Every folder contains a README with a flowchart at the top.
