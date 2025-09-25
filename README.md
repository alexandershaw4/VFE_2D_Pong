# VFE_2D_Pong — Variational Free Energy Pong (2D)

A minimal MATLAB demo of an **active inference** / **variational free energy (VFE)** agent playing a 2D Pong-style task. The agent maintains beliefs over hidden states and selects paddle actions by (approx.) minimizing expected free energy.

> Repo: `alexandershaw4/VFE_2D_Pong` (MATLAB) :contentReference[oaicite:0]{index=0}

---

## Quick start

1. **Requirements**
   - MATLAB (R2021b or newer recommended).

2. **Run the demo**
   - Open MATLAB in the repo folder.
   - Execute:
     ```matlab
     runAgent2DPong
     ```
   - This will simulate the environment and display an animation of the agent interacting with the ball and walls (optionally with belief overlays). 

---

## What’s inside§

- `runAgent2DPong.m` — main entry point; runs a full 2D Pong episode with the VFE agent. 
- `simulate2DPong.m` — simple 2D Pong physics/environment stepper. 
- `generativeModel.m` — defines the (factorized) generative model used for inference.  
- `predictObsFromState2D.m` — mapping from latent state to predicted observations.  
- `selectActionEFE2D.m`, `selectActionEFE2D_rollout.m` — action selection via (expected) free-energy evaluation / short rollouts.   
- `plot2DPongAnimation.m`, `plot2DPongAnimation_withBelief.m` — visualization utilities (with/without belief overlays). 

---

## Customize

- **Physics/scene**: edit defaults inside `simulate2DPong.m` (e.g., table size, ball speed).  
- **Agent/model**: tweak priors/variances and observation model in `generativeModel.m` and `predictObsFromState2D.m`.  
- **Policy search / EFE**: adjust horizon or rollout depth in `selectActionEFE2D*.m` to trade off speed vs. performance.

---

## Citation

If you use this code or derive ideas for a demo/teaching material, please cite the repository

