---
title: "Research"
eyebrow: "Research Program & Projects"
description: "Probabilistic machine learning for neural data, neural population modeling, representation geometry, and statistical inference."
url: "/research/"
---

What are the computations that make animals intelligent, and how does the brain actually carry them out? In biological brains, structured computation and neural variability are not always separable. My research uses probabilistic and generative modeling as a disciplined lens for uncovering population structure, circuit coordination, and the role of stochasticity in neural computation.

<div class="nf-callout">
<strong>Current focus:</strong> Developing joint generative models over multi-neuron, multi-timestep spike counts to move beyond conditionally independent firing-rate assumptions—paired with representation geometry and statistical tools that connect raw neural measurements to circuit theory.
</div>

---

## Neural Population Modeling

### [NeuroFlow: Joint Categorical Flow Matching for Neural Population Activity](/research/neuroflow/)
*Center for Theoretical Neuroscience, Zuckerman Institute, Columbia University · Advisor: [Liam Paninski](https://sites.stat.columbia.edu/liam/) · Jan 2026 – Present*  
**Single-author workshop poster accepted to the NeurIPS 2026 Workshop on Symmetry and Geometry in Neural Representations (NeurReps), Findings Track (non-archival).**  
[Project Page & Figures](/research/neuroflow/) · [OpenReview](https://openreview.net/forum?id=FyEqsqyx4q) · [Paper PDF](/papers/neuroflow_neurips_2026.pdf)

Leading models of neural population activity—from latent-variable models to masked neural transformers—predict time-varying firing rates and attach conditionally independent Poisson emissions. Once predicted rates are fixed over a target window, one neuron's deviation from typical trial activity cannot alter the likelihood of another co-fluctuating.

NeuroFlow relaxes this assumption by representing binned spike counts as vertices of categorical probability simplices and learning coupled flow-matching transport across neurons, regions, and time via **Dirichlet** and **Fisher–Rao** probability paths. Implemented as a region-aware PyTorch Transformer shared across five International Brain Laboratory Neuropixels sessions (3,175 trials, 73 probe-region groups, 2,682 neuron identities), the model uses position-wise flow times and visibility masks to support arbitrary conditional sampling (neuron imputation, temporal forecasting, region-level generation, and no-context generation) as well as a dequantization-based joint likelihood bound for testing hypotheses about population organization.

---

## Representation Geometry & Interpretability

### Representational Alignment and Mapping with Implications for Grounding
*Honors Thesis, Brown University · Advisor: [Ellie Pavlick](https://research.google/people/106265/) · Sept 2023 – May 2024*

A single linear layer can project visual embeddings from a vision encoder (CLIP/BEiT) into a frozen language model (GPT-J) and elicit multimodal behavior, which is often taken to imply that visual and linguistic representations are related by a simple linear transformation. Using custom path-patching and activation-intervention tools in PyTorch, I traced where image and text representations actually begin occupying shared subspaces and engaging shared circuits.

Rather than aligning visual features directly onto linguistic ones, the linear projection steers visual latents into an unused pocket of activation space and co-opts early language-model circuitry to transform them before the two modalities converge. If even a deterministic network hides computation inside opportunistically repurposed circuits rather than clean interfaces, studying biological brains—where circuit reuse is intertwined with pervasive stochasticity—requires models that directly probe population coordination rather than assuming intuitive organization.

### Subnetworks and Superposition
*Brown University · Feb 2023 – May 2023*

Used continuous sparsification to isolate task-specific subnetworks within polysemantic vision and language neurons at 10× finer density resolution than gradient-based baselines, examining how distinct subnetworks passing through the same neuron support different semantic functions across tasks.

---

## Bayesian Biomedical & Statistical Inference

### Hierarchical Bayesian Disease-Progression Models in Familial FTD
*Memory and Aging Center, UCSF · Advisor: [John Kornak](https://profiles.ucsf.edu/john.kornak) · Nov 2024 – July 2025*

Implemented and fit hierarchical Bayesian longitudinal disease-progression models in **R**, **Stan**, and **JAGS** (MCMC / Gibbs sampling) to predict symptom onset and disease progression in familial frontotemporal dementia (f-FTD), integrating clinical, neuroimaging, and biomarker measurements across a multidisciplinary clinical research team.

### Identification & Outcome Bounds in Log-Linear Models
*Brown University · Advisor: [Jonathan Roth](https://jonathandroth.github.io/) · Oct 2021 – Oct 2022*

Studied identification limitations of standard log-linear regressions for mean proportional effects and derived alternative estimators characterizing feasible outcome bounds—and the compatible joint distributions of treated and untreated outcomes—using the functional delta method, Hadamard and Gateaux differentiation, and Brownian-bridge arguments. Implemented the estimators in R and Python and evaluated them on unemployment-insurance data.

---

## Ongoing Interests

- **Multi-region population geometry & subspace reuse:** Combining joint generative models with geometric analyses of large-scale recordings to separate genuine cross-neuron coordination from single-cell rate changes.
- **Stochastic spiking computation:** Building data-constrained probabilistic circuit models capturing dispersion, synchrony, and statefulness to understand when neural variability is noise to reject and when it is a functional ingredient of computation.
- **Statistical tools for brain measurements:** Spike sorting, animal motion tracking and pose estimation, modeling non-spiking activity, and mathematical links between spiking and rate-based networks.
