# AMI Labs World Models — Applied Open-Source Portfolio (`drmysore`)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![PyTorch](https://img.shields.io/badge/PyTorch-2.x-EE4C2C.svg)](https://pytorch.org/)
[![Tests](https://img.shields.io/badge/Tests-118%2F118%20Passing-2ea44f.svg)](#repository-suite)
[![Live Showcase](https://img.shields.io/badge/Live%20Showcase-GitHub%20Pages-6366f1.svg)](https://drmysore.github.io/ami-world-models-hub/)

An end-to-end, reproducible **8-project (9-repository)** open-source engineering and experimental portfolio implementing, reproducing, and extending **AMI Labs' (Advanced Machine Intelligence Labs) & FAIR's 2026 JEPA World-Model research stack**—from `SIGReg` stability and counterfactual hindsight to object-level causal interventions, dense V-JEPA 2.1 robotic grasping, VL-JEPA selective decoding, hierarchical planning, Multiple Shooting, and search-free bidirectional intent control.

Every single number in this portfolio comes directly from real PyTorch training and evaluation runs (**118 / 118 automated `pytest` checks passing**, 16 high-resolution plots, zero mocked metrics, single-thread CPU reproducible).

**Live Interactive Showcase:** https://drmysore.github.io/ami-world-models-hub/

---

## Repository Suite (9 Public Repositories)

### Wave 1 — Core Foundations, Counterfactuals, Hierarchies & Gradient Planning

| # | Repository | Paper Basis | Core Capability | Tests | Headline Measured Result |
|:-:|:---|:---|:---|:-:|:---|
| **1** | [`lewm-control-anomaly-lab`](https://github.com/drmysore/lewm-control-anomaly-lab) | **LeWorldModel (LeWM)** *(arXiv:2603.19312)* | 2-loss end-to-end JEPA (`SIGReg`), latent CEM planning, physical surprise VoE detector | 14/14 | **100.0%** visual planning; **0.910 AUROC** anomaly detection; **0.961** probe $R^2$ (vs. `0.275` collapsed) |
| **2** | [`counterfactual-jepa-whatif`](https://github.com/drmysore/counterfactual-jepa-whatif) | **Counterfactual World Models** *(arXiv:2611.24778)* | Zero-retraining residual reuse, hindsight planning, Bad Decision vs. Bad Luck attribution | 17/17 | State $R^2$: **0.963** Boat / **0.992** Drone (vs. `0.360` / `0.635`); $O(h^2)$ slope **`1.93`**; **97.5%** drone hindsight |
| **3** | [`hjepa-hierarchical-planner`](https://github.com/drmysore/hjepa-hierarchical-planner) | **H-JEPA** *(arXiv:2610.06805, ICLR 2027)* | 3-level multi-timescale ($\Delta t \in \{1,4,12\}$) subgoal hierarchy with visual distractors | 17/17 | 2-doorway planning: **10.0% (Flat) → 50.0% (2-Lvl) → 70.0% (3-Lvl)**; **99.0%+** distractor invariance |
| **4** | [`jepa-planner-benchmark`](https://github.com/drmysore/jepa-planner-benchmark) | **Multiple Shooting for World Models** *(arXiv:2612.27954)* | ALM Multiple Shooting vs. Single-Shooting GD vs. CEM vs. Random across 3 tasks & 4 horizons | 27/27 | **3.7× lower error** & **8× lower grad norm** vs. SS-GD on `ObstacleAvoid2D`; only `PendulumSwingUp` stabilizer |

### Wave 2 — Causal Objects, Dense Robotics, Vision-Language & Search-Free Bidirectional Control

| # | Repository | Paper Basis | Core Capability | Tests | Headline Measured Result |
|:-:|:---|:---|:---|:-:|:---|
| **5** | [`causal-jepa-object-wm`](https://github.com/drmysore/causal-jepa-object-wm) | **Causal-JEPA (C-JEPA)** *(arXiv:2602.11389, ICML 2026)* | Object-level latent masking interventions & ultra-compact slot MPC | 11/11 | **91.7%** CF intervention acc (`+13.3 pts`); **83.3%** MPC pushing with **93.75% fewer tokens** (`3.3×` faster) |
| **6** | [`vjepa21-dense-robotics`](https://github.com/drmysore/vjepa21-dense-robotics) | **V-JEPA 2.1** *(arXiv:2603.14482)* | Dense predictive loss + deep self-supervision + action-conditioned tabletop grasping | 10/10 | **`0.690` mIoU** (`+6.27%`), **`-15.8%`** keypoint err; **`70.0%`** reach / **`55.0%`** grasp / **`45.0%`** PnP (vs. `30%` V-JEPA 2-AC) |
| **7** | [`vl-jepa-embedding-vqa`](https://github.com/drmysore/vl-jepa-embedding-vqa) | **VL-JEPA** *(arXiv:2512.10942)* | Continuous embedding-space VQA, zero-shot retrieval, selective stream decoding | 12/12 | **76.5% Top-1 / 96.5% Top-3** with **2.2× fewer params**, **`44.4×`** faster ranking, **88.7%** decoder calls saved |
| **8** | [`bidirectional-intent-jepa`](https://github.com/drmysore/bidirectional-intent-jepa) | **ReWorldModel + INTACT** *(arXiv:2607.26056, Dec 2026)* | Forward+backward meet-in-the-middle planning & zero-search amortized intent policy | 10/10 | **`0.9975`** probe $R^2$; **87.5%** long-horizon bidirectional nav (`+50 pp`); **`70.0×` faster** search-free intent (`0.51 ms`) |

### Hub & Public Showcase
| # | Repository | Purpose |
|:-:|:---|:---|
| **9** | [`ami-world-models-hub`](https://github.com/drmysore/ami-world-models-hub) | Cross-project quantitative synthesis, GitHub Pages site ([`docs/index.html`](docs/index.html)), and community launch drafts ([`publish/`](publish/)) |

---

## Highlights Across All 8 Pillars

### Wave 1 Visual Results
![LeWorldModel Training and Collapse](docs/assets/training_and_collapse.png)
![Counterfactual R2 and Scaling](docs/assets/counterfactual_r2_and_scaling.png)
![H-JEPA vs Flat Planning](docs/assets/hierarchy_vs_flat.png)
![Planner Horizon Scaling](docs/assets/planner_horizon_scaling.png)

### Wave 2 Visual Results
![Causal-JEPA Interventions](docs/assets/counterfactual_interventions.png)
![Causal-JEPA Token Efficiency](docs/assets/token_efficiency_mpc.png)
![V-JEPA 2.1 Dense Features](docs/assets/dense_features_comparison.png)
![V-JEPA 2.1 Robotic Grasping](docs/assets/robotic_grasping_eval.png)
![VL-JEPA vs Autoregressive VLM](docs/assets/vljepa_vs_autoregressive.png)
![VL-JEPA Selective Stream Decoding](docs/assets/selective_decoding_stream.png)
![Bidirectional vs Search-Free Intent](docs/assets/bidirectional_vs_intent_benchmark.png)
![Corridor Navigation Trajectories](docs/assets/corridor_trajectories.png)

---

## Public Arena & Launch Assets (`publish/`)
- **Live Site:** https://drmysore.github.io/ami-world-models-hub/
- [`publish/linkedin_launch_post.md`](publish/linkedin_launch_post.md) — Updated 8-project LinkedIn announcement
- [`publish/x_twitter_thread.md`](publish/x_twitter_thread.md) — Technical X/Twitter thread
- [`publish/technical_blog_post.md`](publish/technical_blog_post.md) — Deep-dive article
- [`publish/github_profile_snippet.md`](publish/github_profile_snippet.md) — Ready-to-paste `drmysore/drmysore` GitHub Profile README section

## License
MIT License — Copyright (c) 2026 `drmysore`. See [LICENSE](LICENSE).
