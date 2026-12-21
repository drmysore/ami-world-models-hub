# LinkedIn Launch Post — AMI Labs World Models Portfolio

Over the past week, I built and benchmarked a 4-repository open-source engineering suite reproducing and extending **AMI Labs' 2026 JEPA World-Model research stack**—entirely from raw pixels in PyTorch, with 75 automated tests and reproducible CPU benchmarks.

Why world models instead of scaling LLMs alone? Because physical reliability, safety guardrails, and planning require predicting the consequences of actions in abstract representation space—not hallucinating pixels or tokens.

Here is what emerged when running all four pillars head-to-head:

1. **LeWorldModel (`SIGReg`) — Stability & Physical Surprise Anomaly Detection** (*arXiv:2603.19312*)
   - Removing `SIGReg` caused a **245× latent collapse** that made prediction MSE look near-zero (`3.2e-5`) while destroying physical semantics (probe R² `0.275` vs. **`0.961`**).
   - With `SIGReg`, latent CEM planning hit **100% goal-reaching success** (including cross-room doorway navigation) and multi-step prediction surprise detected unphysical anomalies (teleportation, wall-phasing, actuator faults) at **0.910 AUROC**.
   - Repo: https://github.com/drmysore/lewm-control-anomaly-lab

2. **Counterfactual World Models — "What If?" Without Retraining** (*arXiv:2611.24778*)
   - Using zero-retraining residual reuse ($\hat{z}_{t+1}(a') = z_{t+1} + \mu(H_t, a') - \mu(H_t, a_t)$), counterfactual state R² jumped from `0.360` → **`0.963`** on a boat in hidden currents and `0.635` → **`0.992`** on a drone in wind gusts.
   - Hindsight planning jumped from `9.2%` → **`56.7%`** (Boat) and `30.0%` → **`97.5%`** (Drone), with **91.0% accuracy** separating Bad Decisions from Bad Luck—and confirmed the exact $O(h^2)$ scaling law (fitted slope **`1.93`**) plus the multiplicative-disturbance failure boundary.
   - Repo: https://github.com/drmysore/counterfactual-jepa-whatif

3. **H-JEPA — Hierarchical Visual Planning Under Distractors** (*arXiv:2610.06805*)
   - Stacking 3 independent JEPA levels ($\Delta t \in \{1, 4, 12\}$) boosted long-horizon 2-doorway planning from **10.0% (Flat JEPA) → 50.0% (2-Level) → 70.0% (3-Level)** while filtering out moving background distractors at **98.9%–99.4% invariance**.
   - Repo: https://github.com/drmysore/hjepa-hierarchical-planner

4. **Multiple Shooting for Latent-Space Planning** (*arXiv:2612.27954*)
   - Comparing Random Shooting, CEM, Single-Shooting GD, and Augmented Lagrangian Multiple Shooting across 3 tasks and 4 horizons ($H \in \{6, 12, 20, 30\}$): Multiple Shooting reduced `ObstacleAvoid2D` error **3.7×** vs. Single-Shooting GD (`0.235` vs. `0.870`), cut max gradient norms **8×**, and was the **only planner** to achieve upright stabilization on torque-limited `PendulumSwingUp`.
   - Repo: https://github.com/drmysore/jepa-planner-benchmark

Full portfolio hub, interactive analysis, and reproducible benchmarks:
https://github.com/drmysore/ami-world-models-hub

If you're building in physical AI, robotics, industrial control, or JEPA world models, I'd love to compare notes!

#WorldModels #AMILabs #JEPA #PhysicalAI #Robotics #MachineLearning #OpenSource #PyTorch
