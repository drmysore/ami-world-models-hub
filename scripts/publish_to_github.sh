#!/usr/bin/env bash
set -euo pipefail

# Publishes all 5 AMI Labs World-Model repositories under GitHub user `drmysore`.
# Prerequisites: `gh auth status` must succeed (authenticated as drmysore).

OWNER="${GITHUB_OWNER:-drmysore}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

declare -A DESCRIPTIONS=(
  ["lewm-control-anomaly-lab"]="LeWorldModel (SIGReg) pixel-space JEPA world model for latent CEM control and physical surprise anomaly detection (arXiv:2603.19312)"
  ["counterfactual-jepa-whatif"]="Counterfactual World Models: zero-retraining residual-reuse JEPA for 'What If?' reasoning, hindsight planning, and fault attribution (arXiv:2611.24778)"
  ["hjepa-hierarchical-planner"]="H-JEPA: 3-level end-to-end hierarchical JEPA world models for long-horizon visual planning with distractor invariance (arXiv:2610.06805)"
  ["jepa-planner-benchmark"]="Benchmarking latent-space world-model planners: Augmented Lagrangian Multiple Shooting vs Single-Shooting GD, CEM, and Random Shooting (arXiv:2612.27954)"
  ["ami-world-models-hub"]="AMI Labs 2026 JEPA World Models portfolio hub, cross-project quantitative analysis, GitHub Pages showcase, and technical write-ups"
)

REPOS=(
  "lewm-control-anomaly-lab"
  "counterfactual-jepa-whatif"
  "hjepa-hierarchical-planner"
  "jepa-planner-benchmark"
  "ami-world-models-hub"
)

echo "Checking GitHub CLI authentication..."
gh auth status

for repo in "${REPOS[@]}"; do
  REPO_PATH="${ROOT_DIR}/${repo}"
  DESC="${DESCRIPTIONS[$repo]}"
  echo ""
  echo "=== Publishing ${OWNER}/${repo} from ${REPO_PATH} ==="
  if gh repo view "${OWNER}/${repo}" >/dev/null 2>&1; then
    echo "Repository ${OWNER}/${repo} already exists; pushing main..."
    git -C "${REPO_PATH}" remote set-url origin "https://github.com/${OWNER}/${repo}.git" 2>/dev/null || \
      git -C "${REPO_PATH}" remote add origin "https://github.com/${OWNER}/${repo}.git"
    git -C "${REPO_PATH}" push -u origin main
  else
    gh repo create "${OWNER}/${repo}" --public --description "${DESC}" --source="${REPO_PATH}" --remote=origin --push
  fi
done

echo ""
echo "All 5 repositories are published under https://github.com/${OWNER}!"
echo "Tip: Enable GitHub Pages on ${OWNER}/ami-world-models-hub (branch: main, folder: /docs) to launch the live showcase."
