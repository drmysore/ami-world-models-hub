# AMI Labs World Models — Applied Open-Source Portfolio (`drmysore`)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![PyTorch](https://img.shields.io/badge/PyTorch-2.x-EE4C2C.svg)](https://pytorch.org/)
[![Tests](https://img.shields.io/badge/Tests-200%2F200%20Passing-2ea44f.svg)](#repository-suite)
[![Focus](https://img.shields.io/badge/Focus-JEPA%20%26%20Beyond--JEPA%20World%20Models-6366f1.svg)](#scientific-findings)

An end-to-end, reproducible engineering and experimental portfolio implementing, reproducing, and extending **AMI Labs' (Advanced Machine Intelligence Labs) 2026 JEPA & Beyond-JEPA world-model research stack**—from pixel-level representation stability (`SIGReg`) and physical anomaly detection to counterfactual hindsight reasoning, hierarchical subgoal planning, Augmented Lagrangian Multiple Shooting, and our unified **`OmniFlow-WM`** architecture overcoming deterministic JEPA's four failure modes.

Every number in this hub comes directly from real PyTorch training and evaluation runs (75 AMI Labs core tests + 125 `jepa-frontier-research-2026` tests = **200/200 automated `pytest` checks passing**, zero mocked metrics, single-thread CPU reproducible).

---

## Repository Suite

| # | Repository | Research Line | Core Capability | Tests | Headline Result |
|:-:|:---|:---|:---|:-:|:---|
| **1** | [`lewm-control-anomaly-lab`](https://github.com/drmysore/lewm-control-anomaly-lab) | **LeWorldModel (LeWM)** *(arXiv:2603.19312)* | 2-loss end-to-end JEPA (`SIGReg`), latent CEM planning, physical surprise VoE detector | 14/14 | **100.0%** visual planning success; **0.910 AUROC** anomaly detection; **0.961** probe $R^2$ (vs. `0.275` collapsed JEPA) |
| **2** | [`counterfactual-jepa-whatif`](https://github.com/drmysore/counterfactual-jepa-whatif) | **Counterfactual World Models** *(arXiv:2611.24778)* | Zero-retraining residual reuse, hindsight planning, Bad Decision vs. Bad Luck attribution | 17/17 | Counterfactual $R^2$: **0.963** Boat / **0.992** Drone (vs. `0.360` / `0.635` factual); **$O(h^2)$ slope = `1.93`**; **97.5%** drone hindsight planning |
| **3** | [`hjepa-hierarchical-planner`](https://github.com/drmysore/hjepa-hierarchical-planner) | **H-JEPA** *(arXiv:2610.06805)* | 3-level multi-timescale ($\Delta t \in \{1,4,12\}$) subgoal hierarchy with visual distractors | 17/17 | Long-horizon 2-doorway success: **10.0% (Flat) → 50.0% (2-Lvl) → 70.0% (3-Lvl)**; **99.0%+** distractor invariance |
| **4** | [`jepa-planner-benchmark`](https://github.com/drmysore/jepa-planner-benchmark) | **Multiple Shooting for World Models** *(arXiv:2612.27954)* | ALM Multiple Shooting vs. Single-Shooting GD vs. CEM vs. Random across 3 tasks & 4 horizons | 27/27 | **3.7× lower error** than Single-Shooting GD on `ObstacleAvoid2D` (`0.235` vs. `0.870`), **8× lower gradient norm**, only planner to stabilize `PendulumSwingUp` |
| **5** | [`jepa-frontier-research-2026`](https://github.com/drmysore/jepa-frontier-research-2026) | **Wave 4 Beyond-JEPA & `OmniFlow-WM`** *(Flow / S / MoP / SG / Fork / Causal-JEPA)* | Rectified-Flow trajectories, Hard-WTA MoP, Semigroup associativity, Fork contrast, Risk-Sensitive Epistemic MPPI | 125/125 | **`OmniFlow-WM`** beats param-matched Det-JEPA on all 4 axes: **5.9×** multimodal, **14.1×** OOD MSE, **6.0×** `h=8` drift, **100% vs 12.5%** planning, **0.990** OOD AUROC |
| **6** | [`ami-world-models-hub`](https://github.com/drmysore/ami-world-models-hub) | **Portfolio Hub & Public Arena** | Unified cross-project analysis, GitHub Pages showcase (`docs/`), and technical write-ups (`publish/`) | — | Unified visual showcase, live static site, and ready-to-publish community launch kit |

---

## Cross-Project Quantitative Synthesis

### 1. Preventing Collapse & Detecting Physical Surprises (`lewm-control-anomaly-lab`)
Removing `SIGReg` ($\lambda = 0$) causes a **$245\times$ latent amplitude collapse** (`mean_std` drops from `0.932` to `0.0038`) that makes prediction MSE look deceptively tiny (`3.2e-5`) while destroying physical semantics (probe $R^2$ drops from **`0.961`** to `0.275`) and collapsing cross-room visual planning from **`100.0%`** to `0.0%`. Using multi-step latent prediction error on the healthy `SIGReg` representation yields **`0.910` overall AUROC** (`1.000` on teleportation and wall-phasing anomalies) for industrial/robotics violation-of-expectation monitoring.

![LeWorldModel Training and Collapse](docs/assets/training_and_collapse.png)
![LeWorldModel Planning and Surprise](docs/assets/planning_and_surprise.png)

---

### 2. Asking "What If?" Without Retraining (`counterfactual-jepa-whatif`)
Given an observed pixel transition $(o_t, a_t, o_{t+1})$ affected by an unseen disturbance (hidden river current or wind gust), applying residual reuse $\hat{z}_{t+1}(a') = z_{t+1} + \mu(H_t, a') - \mu(H_t, a_t)$ requires **zero counterfactual training pairs and zero extra parameters**:
- **`BoatCurrentEnv`:** State $R^2$ jumps from `0.360` (standard JEPA) to **`0.963`**; hindsight planning rises from `9.2%` (oracle without outcome) to **`56.7%`**.
- **`DroneWindEnv`:** State $R^2$ jumps from `0.635` to **`0.992`**; hindsight planning reaches **`97.5%`** (vs. `30.0%` oracle without outcome).
- **Controlled Failure Mode (`MultiplicativeDisturbanceEnv`):** When the hidden disturbance scales the command rather than acting additively, residual reuse degrades (`0.621` → `0.289`), confirming the paper's theoretical boundary.
- **Scaling Law:** Empirical physical error scales with step duration $h$ at slope **`1.93`**, confirming the theoretical $O(h^2)$ interaction bound.
- **Attribution:** Classifies **Bad Decision vs. Bad Luck** with **`91.0%`** accuracy across 100 balanced episodes.

![Counterfactual R2 and Scaling](docs/assets/counterfactual_r2_and_scaling.png)
![Hindsight Planning Trajectories](docs/assets/hindsight_planning_trajectories.png)

---

### 3. Hierarchical Subgoal Planning Under Distractors (`hjepa-hierarchical-planner`)
Flat JEPA models struggle on long-horizon multi-doorway navigation because rollout error compounds and action search expands exponentially. Stacking independent JEPA levels ($\Delta t \in \{1, 4, 12\}$) where top levels set subgoals for lower levels transforms long-horizon control on `FourRoomDistractorEnv`:
- **2-Doorway Long-Horizon Success:** `10.0%` (1-Level Flat) → `50.0%` (2-Level H-JEPA) → **`70.0%`** (3-Level H-JEPA); overall success rises from `53.3%` to **`83.3%`**.
- **Distractor Invariance:** Raw pixels carry `0.451` distractor $R^2$ (`54.9%` invariance), whereas all three H-JEPA levels suppress fast moving background distractors to `< 0.011` $R^2$ (**`98.9%–99.4%`** invariance) while raising Level-3 macro-position $R^2$ to **`0.983`**.

![H-JEPA vs Flat Planning](docs/assets/hierarchy_vs_flat.png)
![H-JEPA Subgoal Trajectories](docs/assets/subgoal_trajectories.png)

---

### 4. Multiple Shooting vs. Single-Shooting GD & CEM (`jepa-planner-benchmark`)
Unrolling a learned latent predictor over long horizons ($H = 20\text{–}30$) creates ill-conditioned gradients (`max||grad|| = 4.95`) and traps Single-Shooting Gradient Descent in barrier local minima (`0.0%` success on `ObstacleAvoid2D` at $H=30$). **Augmented Lagrangian Multiple Shooting** introduces intermediate shooting latents $\tilde{z}_{1:H}$ warm-started between $z_0$ and $z_{\text{goal}}$:
- **`ObstacleAvoid2D` ($H=30$):** Cuts final error by **$3.7\times$** vs. Single-Shooting GD (`0.235` vs. `0.870`), raises success to **`50.0%`** (`62.5%` at $H=20$), and reduces gradient norm **$8\times$** (`0.610` vs. `4.948`).
- **`PendulumSwingUp` ($H=30$):** The **only** planner among the four to achieve upright stabilization (`12.5%` success, driving ALM dynamics defect from `0.671` → `0.0745`).

![Planner Horizon Scaling](docs/assets/planner_horizon_scaling.png)
![Pareto and Trajectories](docs/assets/pareto_and_trajectories.png)

---

### 5. Going Beyond Deterministic JEPA (`jepa-frontier-research-2026` — Wave 4 & `OmniFlow-WM`)
Standard 1-step deterministic JEPA world models suffer from four structural failure modes: **multimodal mean collapse** (*The JEPA Paradox*, `arXiv:2607.23531`), **OOD visual distractor degradation**, **long-horizon rollout drift**, and **zero epistemic uncertainty / test-time compute scaling**. Wave 4 implements **Flow-JEPA** (`arXiv:2608.29029`), **S-JEPA** (`arXiv:2611.09302`), **MoP-JEPA** (`arXiv:2607.05238`), **Semigroup-JEPA** (`arXiv:2609.10464`), **Fork-JEPA**, **Causal-JEPA** (`arXiv:2602.11389`), and our unified **`OmniFlow-WM`** (`data/beyond_jepa_metrics.json`):
- **Defeating Multimodal Mean Collapse (`MoP-JEPA` / `S-JEPA`):** Invalid-midpoint rate drops from `100.0%` (Deterministic JEPA) to **`3.52%`** (`S-JEPA`) and **`0.46%`** (`MoP-JEPA`, **`14.5×`** lower Chamfer error `1.1809 → 0.0814`, `100%` mode coverage, `1.000` OOD AUROC).
- **OOD Visual Robustness (`Flow-JEPA`):** Raises OOD linear probe $R^2$ from `0.541` to **`0.845`**, cuts OOD rollout MSE **`1.62×`** (`0.306 → 0.189`), lifts OOD CEM planning from `68.8%` to **`81.3%`**, and scales monotonically with ODE steps (`N=1 → 8`, **3.20×** lower clean MSE).
- **Long-Horizon Associativity & Action Attribution (`SG-JEPA` + `Fork-JEPA`):** Cuts `h=8` LRC drift **`3.06×`** (`0.885 → 0.289`), cuts direct-vs-1-step gap **`8.03×`**, and lifts counterfactual action ranking under distractors from `89.84%` to **`97.27%`**.
- **Unified `OmniFlow-WM` (Parameter-Matched ~21.4K vs 21.2K Det-JEPA):** Simultaneously achieves **`5.9×`** lower multimodal error (`1.3005 → 0.2214`), **`14.1×`** lower OOD rollout MSE (`0.9155 → 0.0649`), **`6.0×`** lower `h=8` LRC drift (`0.5445 → 0.0908`), **`100.0%` vs `12.5%`** planning success, **`100.0%` vs `50.0%`** stochastic hazard avoidance, **`0.990`** OOD anomaly AUROC, and **`4.69×`** test-time particle scaling (`K=1 → 8`).

---

## Publishing & Public Arena Assets

- **GitHub Pages Showcase:** [`docs/index.html`](docs/index.html) — static showcase ready for GitHub Pages (`Settings → Pages → main /docs`).
- **Community Launch Kit (`publish/`):**
  - [`publish/linkedin_launch_post.md`](publish/linkedin_launch_post.md)
  - [`publish/x_twitter_thread.md`](publish/x_twitter_thread.md)
  - [`publish/technical_blog_post.md`](publish/technical_blog_post.md)
  - [`publish/github_profile_snippet.md`](publish/github_profile_snippet.md)
- **Automated GitHub Publisher:** Run `bash scripts/publish_to_github.sh` once `gh auth login` is configured to create and push all 5 repositories under `github.com/drmysore`.

## License

MIT License — Copyright (c) 2026 `drmysore`. See [LICENSE](LICENSE).
