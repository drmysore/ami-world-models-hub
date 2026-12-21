# Reproducing & Extending AMI Labs' 2026 JEPA World-Model Stack: From `SIGReg` to Counterfactuals, Hierarchies, and Multiple Shooting

*By `drmysore` · December 2026*

In 2026, AMI Labs (Advanced Machine Intelligence Labs) catalyzed a decisive shift in AI research: moving from pixel- and token-level generative prediction toward **Joint-Embedding Predictive Architectures (JEPA)** that learn abstract latent representations of the physical world and plan directly in embedding space.

Rather than merely reading the papers, I built an open-source, reproducible 4-repository engineering suite covering four core pillars of AMI Labs' 2026 research program—every one trained end-to-end from raw 32×32 RGB pixels in PyTorch, validated with 75 automated `pytest` tests, and benchmarked quantitatively.

---

## Pillar 1: Why `SIGReg` Makes End-to-End Pixel JEPA Work (`lewm-control-anomaly-lab`)

**Paper basis:** *LeWorldModel (LeWM)*, Maes et al., arXiv:2603.19312 (March 2026).

Early pixel-space JEPAs required fragile heuristics—EMA target encoders, stop-gradients, or six hand-tuned variance/covariance loss weights—to prevent representation collapse. LeWorldModel reduces the entire objective to two terms: a next-embedding MSE loss plus **SIGReg** (Sketched Isotropic Gaussian Regularizer), which projects latent batches onto random unit directions and applies the Epps-Pulley characteristic-function test against $\mathcal{N}(0, 1)$.

In our `TwoRoomNavEnv` ablation:
- **Unregularized JEPA ($\lambda = 0$)** collapses by **$245\times$** in amplitude (`mean_std = 0.0038`), producing a misleadingly tiny prediction MSE (`3.2e-5`) while wrecking physical linear probe $R^2$ (`0.275`) and cross-room CEM planning (`0.0%`).
- **LeWM with `SIGReg` ($\lambda = 0.06$)** maintains isotropic latents (`mean_std = 0.932`, effective rank `20.65 / 32`), achieves **`0.961` linear probe $R^2$**, hits **`100.0%` closed-loop CEM planning success** (12/12 same-room and 8/8 cross-room doorway tasks), and delivers **`0.910` AUROC** on Violation-of-Expectation physical anomaly detection (`1.000` on teleportation and wall-phasing, `0.869` on reverse-actuator faults, `0.771` on actuator freeze).

**Practical takeaway:** A compact `SIGReg`-trained world model simultaneously serves as both a fast visual controller and an unsupervised industrial/robotics safety monitor.

---

## Pillar 2: Individual Counterfactual Reasoning with Zero Retraining (`counterfactual-jepa-whatif`)

**Paper basis:** *Counterfactual World Models: JEPAs That Reason About "What If"*, Balestriero, LeCun, & Varaku, arXiv:2611.24778 (November 2026).

Standard world models estimate *conditional averages* over unseen disturbances (wind gusts, river currents, actuator drift). When something goes wrong, debugging requires an *individual counterfactual*: what would have happened under an alternative action $a'$ given the **exact same hidden disturbance** that just occurred?

Under smooth additive force dynamics (*natura non facit saltus*), residual reuse answers this with two calls to the frozen factual predictor and one vector addition:
$$\hat{z}_{t+1}(a') = z_{t+1} + \mu(H_t, a') - \mu(H_t, a_t)$$

Across three pixel-rendered simulators:
- **`BoatCurrentEnv`:** State $R^2$ climbs from `0.360` (factual JEPA) to **`0.963`**; hindsight planning recovers the goal-reaching action **`56.7%`** of the time vs. `9.2%` for an oracle that knows the physics mean but not the observed outcome.
- **`DroneWindEnv`:** State $R^2$ climbs from `0.635` to **`0.992`**; hindsight planning hits **`97.5%`** (vs. `30.0%` oracle-without-outcome).
- **Scaling law:** Across transition durations $h \in \{0.1, 0.25, 0.5, 1.0\}$, physical residual-reuse error scales with fitted log-log slope **`1.93`**, confirming the theoretical $O(h^2)$ interaction error bound.
- **Boundary verification:** On `MultiplicativeDisturbanceEnv`, where the unseen disturbance multiplies the command (violating additivity), residual reuse drops (`0.621` → `0.289`)—precisely matching the paper's predicted failure mode.
- **Fault Attribution:** Separating **Bad Decision vs. Bad Luck** reaches **`91.0%`** accuracy across 100 balanced failure episodes.

---

## Pillar 3: Breaking the Long-Horizon Bottleneck with H-JEPA (`hjepa-hierarchical-planner`)

**Paper basis:** *H-JEPA: End-to-End Learning of Hierarchical World Models for Visual Planning*, Zhang et al., arXiv:2610.06805 (October 2026).

Flat world models force a single latent space to represent both fast local dynamics and slow macro-navigation. On `FourRoomDistractorEnv`—four rooms connected by narrow doorways with three moving background distractor objects—flat 1-level JEPA achieves `80%` on short same-room goals but plunges to **`10.0%`** when traversing two doorways.

Stacking three independent JEPA levels ($\Delta t \in \{1, 4, 12\}$) where top-level rollouts produce subgoals for lower levels changes the curve completely:
- **Long-Horizon (2-Doorway) Success:** `10.0%` (1-Level Flat) → `50.0%` (2-Level) → **`70.0%`** (3-Level H-JEPA).
- **Overall Success:** `53.3%` → `80.0%` → **`83.3%`**.
- **Distractor Filtering:** While raw pixels leak moving distractors (`0.451` probe $R^2$, `54.9%` invariance), all three H-JEPA levels suppress distractors to **`98.9%–99.4%`** invariance while Level 3 achieves **`0.983`** macro-position $R^2$.

---

## Pillar 4: Why Planning Algorithms Matter as Much as the World Model (`jepa-planner-benchmark`)

**Paper basis:** *Multiple Shooting for Gradient-Based Planning with World Models*, AMI Labs, arXiv:2612.27954 (December 2026).

Even with an accurate JEPA world model (`val_state_probe_r2 = 0.86–0.94`), planning over horizons $H \in \{6, 12, 20, 30\}$ exposes stark algorithmic tradeoffs:
- **Random Shooting** is ultra-fast (`0.33 ms/step`) but fails completely on non-convex and nonlinear tasks (`12.5%` ObstacleAvoid2D, `0%` Pendulum).
- **Single-Shooting GD** excels on convex `Reach2D` (`100%`) but suffers exploding/ill-conditioned gradients (`max||grad|| = 4.95`) and gets trapped behind barriers (`0.0%` on `ObstacleAvoid2D` at $H=30$).
- **Augmented Lagrangian Multiple Shooting** lifts optimization into joint action-and-latent space $(a_{0:H-1}, \tilde{z}_{1:H})$, warm-starting shooting nodes along the latent chord from $z_0$ to $z_{\text{goal}}$ and progressively tightening dynamics feasibility. On `ObstacleAvoid2D` ($H=30$), it achieves **$3.7\times$ lower final error** than Single-Shooting GD (`0.235` vs. `0.870`) with **$8\times$ smaller gradient norms** (`0.610` vs. `4.948`), and it is the **only planner** to stabilize torque-limited `PendulumSwingUp`.

---

## Explore & Reproduce the Full Suite

All five repositories are MIT-licensed and ready to run in under 60 seconds each on CPU:
- Hub & Visual Showcase: https://github.com/drmysore/ami-world-models-hub
- LeWorldModel Lab: https://github.com/drmysore/lewm-control-anomaly-lab
- Counterfactual World Models: https://github.com/drmysore/counterfactual-jepa-whatif
- H-JEPA Hierarchical Planner: https://github.com/drmysore/hjepa-hierarchical-planner
- JEPA Planner Benchmark: https://github.com/drmysore/jepa-planner-benchmark
