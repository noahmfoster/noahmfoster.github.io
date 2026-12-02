---
title: "NeuroFlow: Joint Categorical Flow Matching for Neural Population Activity"
eyebrow: "NeurIPS 2026 NeurReps Workshop · Findings Track"
authors: "**Noah Foster** · Department of Statistics & Center for Theoretical Neuroscience, Zuckerman Mind Brain Behavior Institute, Columbia University"
venue: "Single-author workshop poster (non-archival) · Advisor: Liam Paninski"
description: "Joint categorical flow matching directly over binned neural population spike counts using Dirichlet and Fisher–Rao probability paths."
url: "/research/neuroflow/"
links:
  - name: "Paper PDF"
    url: "/papers/neuroflow_neurips_2026.pdf"
    primary: true
    event: "neuroflow-pdf"
  - name: "OpenReview"
    url: "https://openreview.net/forum?id=FyEqsqyx4q"
    external: true
    event: "neuroflow-openreview"
  - name: "All Research"
    url: "/research/"
---

## Motivation: Beyond Conditionally Independent Rate Models

Leading models of neural population activity—from latent-variable models such as LFADS to masked neural transformers such as NDT2, MtM, and NeuroPaint—predict a time-varying firing rate for each neuron and connect those rates to observed spikes via a **conditionally independent Poisson emission model**. Once predicted rates are fixed over a target window, the predictive distribution factorizes across neurons and time: one neuron fluctuating away from typical trial activity cannot alter the likelihood of another neuron co-fluctuating.

**NeuroFlow** relaxes that assumption by placing a **coupled generative distribution directly over binned neuron–time spike counts**. Rather than predicting one scalar rate per neuron and time bin, NeuroFlow treats each binned count as a vertex of a categorical probability simplex and learns a continuous-time flow field that transports an entire population spike-count tensor jointly from simplex-valued noise to a discrete population response.

{{< paperfig src="/img/neuroflow/simplex-trajectory.png" width="540px" caption="**Figure 1.** Illustration of a probability-simplex trajectory for a single neuron and time bin. Starting from interior noise sampled from Dir(1), integrating the learned vector field concentrates probability mass on the vertex corresponding to an observed spike count. Across the full recording, the neural network couples transport across the product of all neuron–time simplices." >}}

---

## Method Overview

1. **Categorical simplex representation:** On five multi-probe sessions from the **International Brain Laboratory (IBL) brain-wide map** (3,175 trials, 73 probe–Beryl region groups, 2,682 neuron identities), spike trains are binned into 10-ms bins (500-ms / 50-bin windows) and one-hot encoded on an 11-category probability simplex (counts 0–9 plus a censored 10+ category).
2. **Complementary probability paths:**
   - **Dirichlet flow matching:** Samples interior states from `Dir(1 + t x₁)` and trains a denoising classifier whose predicted endpoint posterior defines a simplex-tangent vector field.
   - **Fisher–Rao (Fisher) flow matching:** Maps the simplex onto the positive orthant of the unit sphere via `x ↦ √x`, turning conditional paths into constant-speed great-circle arcs that reach categorical vertices at finite endpoint `t = 1`.
3. **Region-aware architecture with arbitrary conditioning:** A shared distribution encoder maps `(x_t, t)` at every neuron–time position; probe-local Beryl region encoders aggregate neurons per region; and a shared bidirectional Transformer integrates neural regions with trial-aligned behavioral signals (wheel speed, whisker motion energy, pupil diameter). Assigning **position-wise flow times and visibility masks** allows a single trained model to perform neuron co-smoothing, temporal forecasting, region-level generation, and no-context generation.

{{< paperfig src="/img/neuroflow/fisher-rao-trajectory.png" width="580px" caption="**Figure 4 (Appendix).** A learned Fisher–Rao trajectory during conditional co-smoothing on one masked neuron–time position, evolving from Dir(1) noise (dotted) to the finite-time categorical endpoint t = 1 in square-root simplex coordinates. The vertical red line marks the held-out spike count." >}}

---

## Empirical Findings

To isolate the effect of the output distribution, NeuroFlow is compared against a **matched Poisson rate baseline** sharing the same probe-region encoders, behavioral pathway, and bidirectional Transformer backbone (~4.7M parameters each, evaluated across two seeds and five IBL sessions).

### 1. Competitive marginal prediction alongside joint generation

Giving the model freedom to learn a full joint distribution over discrete counts incurs a modest cost on metrics that reward only position-wise marginals (where NeuroFlow's marginals are estimated via Rao–Blackwellized endpoint averaging over 16 joint trajectories):

| Task | Model | Cat. NLL ↓ | Brier ↓ | Trace corr. ↑ |
| :--- | :--- | :---: | :---: | :---: |
| Neuron co-smoothing | Poisson rate | 0.292 ± 0.028 | 0.158 ± 0.017 | 0.156 ± 0.017 |
| Neuron co-smoothing | **NeuroFlow** | 0.316 ± 0.031 | 0.166 ± 0.018 | 0.107 ± 0.011 |
| Temporal prediction | Poisson rate | 0.299 ± 0.031 | 0.161 ± 0.018 | 0.253 ± 0.014 |
| Temporal prediction | **NeuroFlow** | 0.318 ± 0.033 | 0.167 ± 0.019 | 0.218 ± 0.014 |

### 2. Posterior-predictive population statistics

In complete-neuron co-smoothing (20% of neurons masked across the full 50-bin window and sampled jointly), NeuroFlow closely matches empirical marginal count frequencies—`(0.889, 0.099, 0.012)` for `0`, `1`, and `≥2` spikes vs. `(0.884, 0.106, 0.010)` in held-out data—and achieves a smaller Wasserstein distance on discretized inter-spike intervals (`0.320` vs. `0.484` bins for the rate model). At the same time, the present checkpoints do not outperform the rate baseline across every statistic (for example, producing a heavier upper tail of windowed Fano factors), highlighting clear room for improved architecture and scaling.

{{< paperfig src="/img/neuroflow/posterior-predictive.png" caption="**Figure 2.** Posterior-predictive checks for complete-neuron co-smoothing across marginal calibration (A–B), single-neuron temporal statistics (C–D), and population statistics (E–F), comparing held-out IBL data (black), NeuroFlow (blue), and the matched Poisson rate baseline (orange)." >}}

### 3. Testing a theory-derived population invariance via joint likelihood

Because NeuroFlow defines a continuous probability-flow ODE on the simplex interior, it provides a **dequantization evidence lower bound (ELBO)** on the joint log-likelihood of an entire held-out spike sequence—even with **no observed neural or behavioral context**.

As a proof-of-concept invariance test, we independently circularly shift each neuron's held-out spike train. This preserves every individual neuron's count histogram and circular autocorrelation while breaking cross-neuron temporal alignment. On four held-out test examples, NeuroFlow consistently assigns lower negative log-likelihood bounds to real population activity than to shifted surrogates (`0.0233 ± 0.0016` nats/position), whereas the matched one-pass factorized Poisson baseline is invariant (`0.00001 ± 0.00009`).

{{< paperfig src="/img/neuroflow/neural-authenticity.png" width="480px" caption="**Figure 3.** Proof-of-concept likelihood discrimination with all neural positions scored and no context supplied. Positive values indicate lower negative log-likelihood for real recordings relative to circularly shifted surrogates across four held-out examples." >}}

---

## Outlook: A Probabilistic Interface Between Data and Theory

Showing that real neural circuits violate conditional independence is not a discovery in itself; the broader goal of NeuroFlow is to serve as a **common probabilistic interface between large-scale neural recordings and theories of population organization**. Any theoretical hypothesis can be formulated as an invariance, a controlled surrogate transformation, or a conditioning relation, and tested quantitatively via its effect on joint likelihood and posterior-predictive geometry across sessions, regions, and datasets.

## Citation

```bibtex
@misc{foster2026neuroflow,
  title        = {NeuroFlow: Joint Categorical Flow Matching for Neural Population Activity},
  author       = {Foster, Noah},
  year         = {2026},
  howpublished = {Poster at the NeurIPS 2026 Workshop on Symmetry and Geometry in Neural Representations (NeurReps), Findings Track},
  url          = {https://openreview.net/forum?id=FyEqsqyx4q}
}
```
