## 🌍 AMI Labs / JEPA World Models Research & Engineering Suite (9 Public Repos · 118/118 Tests)

Building reproducible, pixel-to-planning **Joint-Embedding Predictive Architecture (JEPA)** world models inspired by AMI Labs' & FAIR's 2026 research stack — [Live Interactive Showcase](https://drmysore.github.io/ami-world-models-hub/):

| Project | Research Basis | Highlights |
|:---|:---|:---|
| [**`ami-world-models-hub`**](https://github.com/drmysore/ami-world-models-hub) | Portfolio Hub & Live Site | Unified 8-project quantitative analysis, GitHub Pages showcase, and launch write-ups |
| [**`lewm-control-anomaly-lab`**](https://github.com/drmysore/lewm-control-anomaly-lab) | LeWorldModel (`SIGReg`, arXiv:2603.19312) | 100% latent CEM planning, `0.961` probe $R^2$, `0.910` VoE anomaly AUROC |
| [**`counterfactual-jepa-whatif`**](https://github.com/drmysore/counterfactual-jepa-whatif) | Counterfactual World Models (arXiv:2611.24778) | Zero-retraining residual reuse (`0.963–0.992` $R^2$), `97.5%` hindsight planning, $O(h^2)$ slope `1.93` |
| [**`hjepa-hierarchical-planner`**](https://github.com/drmysore/hjepa-hierarchical-planner) | H-JEPA (arXiv:2610.06805, ICLR 2027) | 3-level hierarchy lifts 2-doorway planning `10% → 70%`, `99%+` distractor invariance |
| [**`jepa-planner-benchmark`**](https://github.com/drmysore/jepa-planner-benchmark) | Multiple Shooting (arXiv:2612.27954) | ALM Multiple Shooting cuts obstacle error `3.7×` & gradient norms `8×` vs. Single-Shooting GD |
| [**`causal-jepa-object-wm`**](https://github.com/drmysore/causal-jepa-object-wm) | Causal-JEPA (arXiv:2602.11389, ICML 2026) | `91.7%` counterfactual intervention acc, `83.3%` MPC pushing with `93.75%` fewer tokens (`3.3×` faster) |
| [**`vjepa21-dense-robotics`**](https://github.com/drmysore/vjepa21-dense-robotics) | V-JEPA 2.1 (arXiv:2603.14482) | Dense + deep SSL lifts mIoU to `0.690`, cuts keypoint err `15.8%`, `70%` reach / `55%` grasp / `45%` PnP |
| [**`vl-jepa-embedding-vqa`**](https://github.com/drmysore/vl-jepa-embedding-vqa) | VL-JEPA (arXiv:2512.10942) | `76.5%` Top-1 VQA with `2.2×` fewer params, `44.4×` faster ranking, `88.7%` stream decode calls saved |
| [**`bidirectional-intent-jepa`**](https://github.com/drmysore/bidirectional-intent-jepa) | ReWorldModel + INTACT (arXiv:2607.26056) | `87.5%` long-horizon bidirectional nav (`+50 pp`), `70×` faster search-free intent (`0.51 ms/plan`) |
