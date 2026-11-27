# Multi-Seed Empirical Benchmark of Industrial Recommender Systems
### Netflix-Style Matrix Factorization · Instagram-Style Two-Tower · YouTube-Style Two-Stage Pipeline

[![Python 3.10+](https://img.shields.io/badge/Python-3.10%2B-blue.svg)](https://www.python.org/)
[![TensorFlow 2.x](https://img.shields.io/badge/TensorFlow-2.15%2B-orange.svg)](https://www.tensorflow.org/)
[![Git LFS](https://img.shields.io/badge/Git-LFS%20Enabled-brightgreen.svg)](https://git-lfs.github.com/)
[![IEEE DataPort](https://img.shields.io/badge/IEEE-DataPort%20Benchmark-00629B.svg)](https://ieee-dataport.org/)
[![Runs Verified](https://img.shields.io/badge/Benchmark%20Runs-1%2C440%20Verified-success.svg)](outputs/combined/verificationReport.csv)

---

## 📌 Executive Summary

This repository contains the complete experimental code, raw benchmark data, pre-trained runs, and analytical artifacts for an extensive empirical evaluation of modern recommender architectures.

Rather than relying on single-seed evaluations or narrow synthetic benchmarks, this study evaluates **three fundamental industrial recommender paradigms** across **four real-world multimodal and interaction datasets** under **100 pre-registered random seeds** (1,440 individual neural runs). All models undergo systematic Bayesian/grid hyperparameter tuning on strictly isolated validation splits, and performance is scrutinized across both **sampled-candidate** and **full-catalogue** ranking protocols with rigorous statistical hypothesis testing (paired Wilcoxon tests with Holm–Bonferroni correction).

```mermaid
flowchart LR
    A["Raw Datasets<br/>(IEEE DataPort)"] --> B["Leave-One-Out Split<br/>(Train / Val / Test)"]
    B --> C["Hyperparameter Tuning<br/>(Validation Split)"]
    C --> D["100-Seed Execution<br/>(1,440 Total Runs)"]
    D --> E["Evaluation Protocols<br/>(Sampled & Full-Catalogue)"]
    E --> F["Statistical Tests<br/>(Wilcoxon, Holm, CI95)"]
    F --> G["Publication Artifacts<br/>(LaTeX, 22 Figures, CSVs)"]
```

---

## 🔬 Recommender Architectures Evaluated

The study implements and benchmarks three canonical paradigms that power web-scale recommender engines:

```mermaid
graph TD
    subgraph MF["1. Matrix Factorization (Netflix-Style)"]
        U_MF["User ID"] --> E_U["Latent Embedding P_u"]
        I_MF["Item ID"] --> E_I["Latent Embedding Q_i"]
        E_U --> DOT["Dot Product ⟨P_u, Q_i⟩ + Biases"]
        E_I --> DOT
        DOT --> SIG["Sigmoid / BPR Loss"]
    end

    subgraph TT["2. Two-Tower Neural Network (Instagram-Style)"]
        U_TT["User Features & History"] --> T_U["User Tower (Dense MLP)"]
        I_TT["Item Features / Modality"] --> T_I["Item Tower (Dense MLP)"]
        T_U --> COS["Cosine / Dot Similarity"]
        T_I --> COS
        COS --> SOFTMAX["Sampled Softmax / In-Batch Negatives"]
    end

    subgraph TS["3. Two-Stage Pipeline (YouTube-Style)"]
        ALL_ITEMS["Full Catalogue (N Items)"] --> GEN["Stage 1: Candidate Generator<br/>(High-Recall Two-Tower / Top-K)"]
        GEN --> SHORTLIST["Shortlist (e.g., K=100)"]
        SHORTLIST --> RANKER["Stage 2: Deep Ranker<br/>(Cross-Features & Deep MLP)"]
        RANKER --> TOP_FINAL["Final Recommended List"]
    end
```

1. **Logistic Matrix Factorization (`matrixFactorization` — Netflix-style):**
   - Learns low-rank latent user and item factor spaces with explicit user and item bias terms.
   - Evaluated as an established collaborative-filtering baseline known for strong performance on dense rating matrices.
2. **Two-Tower Neural Network (`twoTower` — Instagram-style):**
   - Employs separate deep feed-forward networks (towers) mapping user context/history and item multimodal descriptors into a shared embedding space.
   - Optimized for fast dual-encoder retrieval via sub-linear nearest-neighbor index search.
3. **Two-Stage Retrieval & Ranking (`twoStage` — YouTube-style):**
   - **Stage 1 (Candidate Generation):** Deep retrieval network pruning the entire item catalogue down to a compact shortlist (e.g., top 100 candidates).
   - **Stage 2 (Scoring / Deep Ranking):** A richer, compute-intensive ranking network incorporating cross-features to precisely sort the candidate shortlist.

---

## 📊 Benchmark Datasets

The benchmark evaluates models across four heterogeneous platforms sourced from **IEEE DataPort**, capturing film ratings, social media post engagements, network graph connectivity, and multimodal short-form video interactions:

| Dataset Identifier | Platform Domain | Interaction Nature | Items / Modalities | Raw Size | Source DOI / Link |
|:---|:---|:---|:---|:---|:---|
| **`netflixDpimf`** | Movie Ratings (Netflix-style) | Explicit ratings ($\ge 4.0$ positive) | 10,681 movies, 95,580 tags | ~265 MB | [10.21227/k00v-rv49](https://ieee-dataport.org/documents/dpimf-dataset) (MovieLens 10M) |
| **`instagramInstaPer`** | Social Media Engagement | Posts & personality metrics | Hashtags, captions, user traits | ~40 MB | [10.21227/78mj-mc84](https://ieee-dataport.org/documents/instaper-dataset-instagram-personality-prediction-using-hashtags) |
| **`instagramGraph`** | Social Graph Topology | Account connection links | Graph adjacency, text features | ~120 MB | [10.21227/ttpk-ra24](https://ieee-dataport.org/documents/instagram) |
| **`youtubeMicroLens`** | Short Video Streaming | Watch interactions & sequences | Multimodal video covers & titles | ~670 MB | [10.21227/rytx-vy31](https://ieee-dataport.org/documents/data-multimodal-recommendation) |

> [!NOTE]
> **Dataset Provenance & DPIMF:** The `netflixDpimf` package on IEEE DataPort bundles the classic **MovieLens 10M** dataset (`ratings.dat`, `movies.dat`, `tags.dat`). When citing, both the IEEE DataPort package DOI and the original GroupLens benchmark citation should be credited.

---

## 📈 Empirical Results & Visualizations

The full benchmark represents **1,440 individual training and testing sessions** (100 distinct random seeds per architecture per dataset).

### Study Execution Flowchart
The complete workflow from dataset ingestion through candidate generation, ranking, and artifact compilation is illustrated below:

![Study Flowchart](outputs/combined/studyFlowchart.png)

### Summary Performance (Mean ± Standard Deviation across 100 Seeds)

Results evaluated under full-catalogue evaluation and sampled candidate ranking ($K=10$):

| Dataset | Architecture | Seeds | Full HR@10 | Full NDCG@10 | Full MRR | Sampled HR@10 | Sampled NDCG@10 | Sampled MRR |
|:---|:---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| **DPIMF** | Matrix Factorization | 100 | **0.0913 ± 0.0036** | **0.0465 ± 0.0020** | **0.0439 ± 0.0019** | **0.3624 ± 0.0055** | **0.2000 ± 0.0034** | **0.1703 ± 0.0032** |
| (MovieLens) | Two-Tower | 100 | 0.0768 ± 0.0045 | 0.0384 ± 0.0023 | 0.0375 ± 0.0020 | 0.3414 ± 0.0072 | 0.1830 ± 0.0038 | 0.1551 ± 0.0034 |
| | Two-Stage | 100 | 0.0784 ± 0.0043 | 0.0384 ± 0.0023 | 0.0350 ± 0.0018 | 0.3196 ± 0.0057 | 0.1743 ± 0.0029 | 0.1492 ± 0.0029 |
| | *Popularity Baseline* | — | 0.0610 | 0.0346 | 0.0335 | 0.2175 | 0.1227 | 0.1110 |
| | *Random Baseline* | — | 0.0011 | 0.0005 | 0.0010 | 0.0100 | 0.0045 | 0.0075 |
| **InstaPer** | Matrix Factorization | 100 | 0.0093 ± 0.0093 | 0.0039 ± 0.0041 | 0.0094 ± 0.0028 | 0.0097 ± 0.0095 | 0.0041 ± 0.0042 | 0.0095 ± 0.0029 |
| | Two-Tower | 100 | **0.0187 ± 0.0094** | **0.0079 ± 0.0042** | **0.0119 ± 0.0032** | **0.0188 ± 0.0094** | **0.0079 ± 0.0042** | **0.0120 ± 0.0032** |
| | Two-Stage | 100 | 0.0091 ± 0.0091 | 0.0040 ± 0.0042 | 0.0083 ± 0.0033 | 0.0092 ± 0.0091 | 0.0041 ± 0.0043 | 0.0085 ± 0.0034 |
| **Insta-Graph**| Matrix Factorization | 100 | **0.0968 ± 0.0045** | **0.0489 ± 0.0027** | **0.0434 ± 0.0024** | **0.3092 ± 0.0056** | **0.1811 ± 0.0036** | **0.1554 ± 0.0035** |
| | Two-Tower | 100 | 0.0797 ± 0.0071 | 0.0393 ± 0.0038 | 0.0364 ± 0.0031 | 0.3008 ± 0.0140 | 0.1684 ± 0.0088 | 0.1431 ± 0.0076 |
| | Two-Stage | 100 | 0.0487 ± 0.0039 | 0.0233 ± 0.0020 | 0.0216 ± 0.0017 | 0.1773 ± 0.0107 | 0.0881 ± 0.0057 | 0.0771 ± 0.0043 |
| **MicroLens** | Matrix Factorization | 100 | **0.0100 ± 0.0015** | **0.0051 ± 0.0009** | **0.0051 ± 0.0007** | **0.0588 ± 0.0034** | **0.0337 ± 0.0020** | **0.0342 ± 0.0017** |
| (YouTube) | Two-Tower | 100 | 0.0039 ± 0.0011 | 0.0018 ± 0.0006 | 0.0023 ± 0.0005 | 0.0383 ± 0.0028 | 0.0197 ± 0.0015 | 0.0221 ± 0.0013 |
| | Two-Stage | 100 | 0.0051 ± 0.0013 | 0.0024 ± 0.0007 | 0.0024 ± 0.0006 | 0.0403 ± 0.0030 | 0.0209 ± 0.0014 | 0.0210 ± 0.0012 |

---

### Empirical Research Graphs

#### 1. Accuracy vs. Computational Cost
Trade-offs between ranking performance (HitRate@10) and computational training cost across platforms:
![Accuracy vs Cost](outputs/combined/figures/figAccuracyVsCostMeanSd.png)

#### 2. Sampled Candidates vs. Full Catalogue Discrepancy
Comparing model rankings under sampled 1,000-candidate pools vs. full-catalogue evaluation reveals critical divergence in evaluation fidelity:
![Sampled vs Full Evaluation](outputs/combined/figures/figSampledVsFull.png)

#### 3. Statistical Significance Across 100 Seeds
Pairwise seed differences and 95% bootstrap confidence intervals with Holm-Bonferroni corrected significance tests:
![Pairwise Seed Differences](outputs/combined/figures/figPairwiseSeedDifferences.png)

#### 4. HitRate@10 Performance Distributions
Violin plots visualizing performance distributions across all 100 seeds alongside popularity and random baselines:
![HitRate@10 Distributions](outputs/combined/figures/figDistributionHr10.png)

#### 5. Anatomy of the Two-Stage Pipeline
Internal breakdown of Candidate Generation recall, Shortlist retention, and Deep Ranker scoring under both protocols:
![Two-Stage Pipeline Anatomy](outputs/combined/figures/figTwoStageAnatomyBothProtocols.png)

---

## 🛠 Repository Structure

```
.
├── trainingAndTesting.ipynb     # Master executable study notebook (Steps 1–28)
├── .gitattributes               # Git LFS routing rules for large archives and data
├── .gitignore                   # Ignores ephemeral caches, checkpoints, and uncompressed runs
├── Dataset/                     # IEEE DataPort benchmark datasets (tracked via Git LFS)
│   ├── dpimf/                   # MovieLens 10M / DPIMF ratings & metadata
│   ├── instaPerDataset/         # Instagram personality & engagement tables
│   ├── instagramGraph/          # Graph adjacency matrices and text features
│   └── dataforMultimodalRecommendation/microlens/  # MicroLens video sequences & covers
└── outputs/                     # Generated experimental outputs and artifacts
    ├── README.md                # Outputs index and overview
    ├── releasePackage.zip       # Full compressed release package (654 MB, Git LFS)
    └── combined/                # Aggregated tables, statistical tests, and figures
        ├── studyFlowchart.png   # Main study pipeline flowchart
        ├── allRunsFlowchart.png # Complete run-hierarchy flowchart
        ├── tableMultiSeed.tex   # Camera-ready publication LaTeX table
        ├── summaryMeanSd.csv    # Benchmark metrics mean & std dev
        ├── pairwiseSeedTests.csv# Statistical hypothesis testing results
        ├── bestConfigs.json     # Hyperparameters chosen during tuning
        ├── seedRegister.csv     # Explicit seed registry (Seeds 1–100)
        └── figures/             # 22 publication-grade vector PDF and PNG figures
```

---

## 🚀 Setup & Reproduction Guide

### 1. Prerequisites
- **Operating System:** Linux, macOS, or Windows with WSL 2.
- **Hardware:** NVIDIA GPU with $\ge 8\text{ GB}$ VRAM recommended (runs automatically fall back to CPU if necessary).
- **Git LFS:** Git Large File Storage must be installed.

### 2. Clone the Repository with Git LFS
```bash
# Clone the repository
git clone https://github.com/MahirShah07/RecommendersSystems-NetflixYoutubeInstagarm.git
cd RecommendersSystems-NetflixYoutubeInstagarm

# Ensure Git LFS pulls the large archives and ratings
git lfs install
git lfs pull
```

### 3. Environment Installation
Create a dedicated Conda or virtual environment:

```bash
conda create -n recsys python=3.10 -y
conda activate recsys

# Install core numerical, deep learning, and evaluation dependencies
pip install tensorflow==2.15.0 numpy pandas scipy matplotlib ipykernel
```

### 4. Running the Benchmark

Open `trainingAndTesting.ipynb` in Jupyter Lab or VS Code:
```bash
jupyter lab trainingAndTesting.ipynb
```

#### Fast Verification (Smoke Test)
To verify your environment without waiting for the full 1,440-run execution, toggle the smoke test flag in **Step 2.2**:
```python
smokeTest = True  # Runs a 3-seed, 2-epoch pass (~10–15 minutes)
```

#### Full Reproducibility Run
Set `smokeTest = False` and execute cells sequentially. The notebook implements deterministic operation pinning (`enable_op_determinism()`) and saves run payloads on the fly, allowing interrupted sessions to resume seamlessly without losing progress.

---

## 📜 Citations & Academic Attribution

If you use this benchmark suite, baseline implementations, or aggregated experimental results in your research, please cite both the individual dataset sources and this repository:

### Bibliographic Citations

1. **Benchmark Suite & Empirical Study:**
   - Mahir Shah. *"Multi-Seed Empirical Benchmark of Industrial Recommender Systems: Matrix Factorization, Two-Tower, and Two-Stage Architectures."* GitHub Repository (2026). [https://github.com/MahirShah07/RecommendersSystems-NetflixYoutubeInstagarm](https://github.com/MahirShah07/RecommendersSystems-NetflixYoutubeInstagarm).

2. **DPIMF Dataset (IEEE DataPort):**
   - Xun Ran. *"DPIMF Dataset."* IEEE DataPort (2025). DOI: [10.21227/k00v-rv49](https://doi.org/10.21227/k00v-rv49).

3. **MovieLens 10M Benchmark (Dataset Origin):**
   - F. Maxwell Harper and Joseph A. Konstan. *"The MovieLens Datasets: History and Context."* *ACM Transactions on Interactive Intelligent Systems (TiiS)* 5, no. 4 (2015): 1–19. DOI: [10.1145/2827872](https://doi.org/10.1145/2827872).

4. **InstaPer Dataset (IEEE DataPort):**
   - Jaideep Singh. *"InstaPer Dataset: Instagram Personality Prediction Using Hashtags."* IEEE DataPort (2025). DOI: [10.21227/78mj-mc84](https://doi.org/10.21227/78mj-mc84).

5. **MicroLens Multimodal Video Dataset (IEEE DataPort):**
   - Haofeng Dong. *"Data for DiMMRec: MicroLens Multimodal Sequential Recommendation."* IEEE DataPort (2026). DOI: [10.21227/rytx-vy31](https://doi.org/10.21227/rytx-vy31).

6. **Instagram Network Graph (IEEE DataPort):**
   - Feihu Che. *"Instagram Account-Connection Graph Dataset."* IEEE DataPort (2024). DOI: [10.21227/ttpk-ra24](https://doi.org/10.21227/ttpk-ra24).

<details>
<summary><b>Click to expand copyable BibTeX entries</b></summary>

```bibtex
@misc{shah2026recsys_benchmark,
  title={Multi-Seed Empirical Benchmark of Industrial Recommender Systems: Matrix Factorization, Two-Tower, and Two-Stage Architectures},
  author={Shah, Mahir},
  year={2026},
  howpublished={\url{https://github.com/MahirShah07/RecommendersSystems-NetflixYoutubeInstagarm}},
  note={GitHub repository with 1,440 experimental runs and statistical significance analysis}
}

@dataset{ran2025dpimf,
  title={DPIMF Dataset},
  author={Ran, Xun},
  year={2025},
  publisher={IEEE DataPort},
  doi={10.21227/k00v-rv49},
  url={https://doi.org/10.21227/k00v-rv49}
}

@article{harper2015movielens,
  title={The MovieLens Datasets: History and Context},
  author={Harper, F. Maxwell and Konstan, Joseph A.},
  journal={ACM Transactions on Interactive Intelligent Systems (TiiS)},
  volume={5},
  number={4},
  pages={1--19},
  year={2015},
  publisher={ACM New York, NY, USA},
  doi={10.1145/2827872}
}

@dataset{singh2025instaper,
  title={InstaPer Dataset: Instagram Personality Prediction Using Hashtags},
  author={Singh, Jaideep},
  year={2025},
  publisher={IEEE DataPort},
  doi={10.21227/78mj-mc84},
  url={https://doi.org/10.21227/78mj-mc84}
}

@dataset{dong2026microlens,
  title={Data for DiMMRec: MicroLens Multimodal Recommendation},
  author={Dong, Haofeng},
  year={2026},
  publisher={IEEE DataPort},
  doi={10.21227/rytx-vy31},
  url={https://doi.org/10.21227/rytx-vy31}
}

@dataset{che2024instagram_graph,
  title={Instagram Account-Connection Graph Dataset},
  author={Che, Feihu},
  year={2024},
  publisher={IEEE DataPort},
  doi={10.21227/ttpk-ra24},
  url={https://doi.org/10.21227/ttpk-ra24}
}
```

</details>

---

## ⚖️ License & Redistribution Terms

- **Source Code & Benchmark Harness:** Released under the [MIT License](LICENSE).
- **Dataset Redistribution Notice:** The raw dataset files in `Dataset/` are distributed for non-commercial academic research under their respective licenses:
  - `Dataset/dpimf` contains data governed by the [GroupLens MovieLens License](Dataset/dpimf/README.html). In accordance with GroupLens terms, users may not redistribute the raw data without separate permission; public distributions should reference the official [GroupLens](https://grouplens.org/datasets/movielens/10m/) and [IEEE DataPort DPIMF](https://ieee-dataport.org/documents/dpimf-dataset) download repositories.
  - Instagram and MicroLens datasets are subject to their respective IEEE DataPort terms of use.
