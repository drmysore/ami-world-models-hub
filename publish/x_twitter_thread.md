# X / Twitter Launch Thread — AMI Labs World Models Open-Source Suite

### Post 1/6 (Hook)
I built, tested (75/75 pytest), and benchmarked a 4-repo open-source engineering suite covering AMI Labs' 2026 JEPA world-model stack—from pixels, on CPU, with real numbers and zero hype.

Here's what actually happens when you run LeWorldModel, Counterfactual JEPA, H-JEPA, and Multiple Shooting head-to-head 🧵👇

Hub: https://github.com/drmysore/ami-world-models-hub

---

### Post 2/6 (Project 1 — LeWorldModel / SIGReg)
1/ **LeWorldModel (`SIGReg`) + Physical Surprise Detection** (arXiv:2603.19312)

Drop `SIGReg` ($\lambda=0$) and your JEPA looks great on MSE (`3.2e-5`)—while collapsing 245× in amplitude and dropping physical probe $R^2$ to `0.275`.

Turn `SIGReg` on:
- Probe $R^2$: **0.961**
- Latent CEM visual planning: **100.0%** (including cross-room doorways!)
- Violation-of-Expectation anomaly detection: **0.910 AUROC** (`1.000` teleport & wall-phase)

https://github.com/drmysore/lewm-control-anomaly-lab

---

### Post 3/6 (Project 2 — Counterfactual World Models)
2/ **Counterfactual World Models: "What If?" with 0 Retraining** (arXiv:2611.24778)

Observed outcome + predictor action contrast ($\hat{z}_{t+1}(a') = z_{t+1} + \mu(H_t,a') - \mu(H_t,a_t)$):
- Boat in hidden current: State $R^2$ `0.360` → **0.963**
- Drone in wind gust: State $R^2$ `0.635` → **0.992**
- Hindsight planning: **56.7%** Boat / **97.5%** Drone (vs 9.2% / 30.0% oracle without outcome)
- Error vs duration $h$ slope: **1.93** (matching $O(h^2)$!)
- Bad Decision vs Bad Luck attribution: **91.0%**

https://github.com/drmysore/counterfactual-jepa-whatif

---

### Post 4/6 (Project 3 — H-JEPA)
3/ **H-JEPA: 3-Level Hierarchical Visual Planning** (arXiv:2610.06805)

On 4-room pixel navigation with moving background distractors:
- 2-doorway long-horizon success: **10.0% (Flat) → 50.0% (2-Lvl) → 70.0% (3-Lvl)**
- Overall success: `53.3%` → **83.3%**
- Background distractor invariance: **98.9%–99.4%** (vs `54.9%` in raw pixels)
- Level-3 macro-position $R^2$: **0.983**

https://github.com/drmysore/hjepa-hierarchical-planner

---

### Post 5/6 (Project 4 — Multiple Shooting Benchmark)
4/ **Multiple Shooting vs Single-Shooting GD vs CEM** (arXiv:2612.27954)

Unrolling a world model for $H=30$ steps breaks naive Single-Shooting GD (`max||grad|| = 4.95`, `0%` on `ObstacleAvoid2D`).

Augmented Lagrangian Multiple Shooting:
- **3.7× lower error** on `ObstacleAvoid2D` (`0.235` vs `0.870`)
- **8× lower gradient norm** (`0.610` vs `4.948`)
- **Only planner** to stabilize torque-limited `PendulumSwingUp`

https://github.com/drmysore/jepa-planner-benchmark

---

### Post 6/6 (CTA)
All 4 repos are MIT-licensed, cleanly tested (75/75 passing), and reproducible in ~60s on CPU—plus a unified GitHub Pages showcase & technical write-up here:

https://github.com/drmysore/ami-world-models-hub

What physical-world benchmark or robotics domain should we add next?
