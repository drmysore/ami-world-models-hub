# LinkedIn Launch Post — Full 8-Project AMI Labs World Models Suite

I just completed and open-sourced an **8-project (9-repository) PyTorch engineering suite** reproducing and benchmarking **AMI Labs' & FAIR's 2026 JEPA World-Model research stack**—from raw pixels, with **118/118 passing tests**, 16 reproducible plots, and a live interactive showcase.

Live Showcase: https://drmysore.github.io/ami-world-models-hub/
Hub Repo: https://github.com/drmysore/ami-world-models-hub

Here are the 8 pillars and what the numbers actually showed:

1. **LeWorldModel (`SIGReg`)** (*arXiv:2603.19312*) — Prevents 245× latent collapse, hits **100% visual CEM planning**, and detects physical anomalies at **0.910 AUROC**.
2. **Counterfactual World Models** (*arXiv:2611.24778*) — Zero-retraining residual reuse lifts state R² to **0.963–0.992**, confirms the $O(h^2)$ scaling law (slope **1.93**), hits **97.5%** drone hindsight planning, and classifies Bad Decision vs. Bad Luck at **91.0%**.
3. **H-JEPA** (*arXiv:2610.06805, ICLR 2027*) — 3-level subgoal hierarchy jumps 2-doorway navigation **10% → 70%** with **99%+** distractor invariance.
4. **Multiple Shooting Benchmark** (*arXiv:2612.27954*) — Cuts obstacle error **3.7×** and gradient norms **8×** vs. Single-Shooting GD, and is the only planner to stabilize `PendulumSwingUp`.
5. **Causal-JEPA (C-JEPA)** (*arXiv:2602.11389, ICML 2026*) — Object-level latent masking reaches **91.7%** counterfactual intervention accuracy and **83.3%** multi-object MPC pushing using **93.75% fewer tokens** (4 slots vs. 64 patches, **3.3× faster**).
6. **V-JEPA 2.1 Dense Robotics** (*arXiv:2603.14482*) — Dense predictive loss + deep self-supervision lifts segmentation mIoU to **0.690** (+6.3%), cuts keypoint error **15.8%**, and boosts zero-shot robotic reach (**70% vs. 30%**), grasp (**55% vs. 30%**), and pick-and-place (**45% vs. 30%**).
7. **VL-JEPA Selective Decoding** (*arXiv:2512.10942*) — Beats a 2.2× larger autoregressive VLM on 96-way VQA (**76.5% vs. 65.0%**), ranks **44.4× faster**, and cuts stream decoder calls by **88.7%** via embedding-drift gating (**2.84×** end-to-end speedup).
8. **Bidirectional + Search-Free Intent (`ReWorldModel` + `INTACT`)** (*arXiv:2607.26056*) — Meet-in-the-middle forward+backward planning hits **87.5%** on long S/U-corridors (+50 pp over Forward CEM), while amortized search-free intent runs **70× faster** (`0.51 ms/plan`).

All 9 repositories are MIT-licensed and open on GitHub under `drmysore`. Would love feedback from anyone working on physical AI, JEPA, or robotics!

#WorldModels #AMILabs #JEPA #PhysicalAI #Robotics #MachineLearning #OpenSource #PyTorch
