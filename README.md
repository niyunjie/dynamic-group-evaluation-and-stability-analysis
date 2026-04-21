# Dynamic TOPSIS-Driven Group Evaluation Dynamical System

_A course paper inspired by dynamical systems, consensus, and Lyapunov stability._

This is a course paper I completed for the course "Decision Making and Group Decision Making."  
More precisely, it was a sudden idea I had after taking the two courses "Dynamical System Stability" and "Decision Making and Group Decision Making": what I wanted to do was not a static ranking, but rather:

> When the evaluation objects themselves change over time, and the evaluators also influence each other, can group evaluation be modeled as a continuous-time dynamical system?

Around this question, I constructed a group evaluation model driven by dynamic TOPSIS inputs and equipped with a consensus coupling term, further discussed its stability, and used numerical simulations to verify the system behavior.

## Paper Information

- Course: Decision Making and Group Decision Making
- Author: Yunjie Ni
- Student ID: 1320231081
- School: School of Automation
- Supervisor: Prof. Fujun Hou
- Full course paper (Chinese):
  - [PDF version](paper/dynamic-topsis-group-evaluation.pdf)

<p align="center">
  <img src="assets/previews/paper-cover_en.png" alt="paper cover" width="46%" />
  <img src="assets/previews/paper-abstract_en.png" alt="paper abstract" width="46%" />
</p>

## Conclusion: What I most want to express in this course paper

- Formulate the group evaluation problem as a **continuous-time dynamical system**;
- Put dynamic TOPSIS and group consensus, which are handled separately, into the same model;
- Use the **Lyapunov method** to analyze stability;
- How the system evolves, why it is stable, and why different input patterns lead to different results.

## Why did I think this way?

Many multi-attribute decision-making methods that I usually come across, for example AHP and TOPSIS, by default face a rather static problem:

- Indicator values are given;
- The evaluation time is fixed;
- The opinions of all evaluators are finally aggregated into one result.

I think many real systems are not like this, and static evaluation methods are somewhat oversimplified.

I think:

1. The benefits, costs, and risks of a target do not remain unchanged throughout the whole evaluation process.
2. Evaluators are not completely independent, and discussion, reference, and mutual influence will have an impact.
3. If the external environment is changing and the internal judgments are also being coordinated, then in the end it should not only be regarded as one static result.

So my question is:

**Can group evaluation be understood as a dynamical system that is "driven by external inputs while also having an internal coupling structure"?**

This is the core starting point of this course paper.

## Method: What exactly did I do

### 1. Construct time-varying external inputs

Instead of directly using a static decision matrix, I first constructed a decision matrix `D(t)` that changes over time, and then, through normalization, weighting, and dynamic TOPSIS, obtained the input `u_i(t)` corresponding to each target at each moment.

After doing this, TOPSIS is no longer just a "final ranking tool" here, but becomes the system's **external driving signal generator**.

<p align="center">
  <img src="assets/diagrams/dynamic-topsis-flowchart.svg" alt="dynamic topsis flowchart" width="78%" />
</p>

### 2. Regard group evaluation as a continuous-time model

There exist target `i` and evaluator `k`, and the evaluation state is denoted by `x_i^(k)(t)`.  
Then let it be subject to two effects at the same time:

- Move closer to the dynamic TOPSIS input `u_i(t)`;
- Gradually reach consensus with other evaluators.

The model can be written as:

```text
d x_i^(k)(t) / dt
= -alpha * (x_i^(k)(t) - u_i(t))
  + beta * sum_j a_kj * (x_i^(j)(t) - x_i^(k)(t))
```

Among them:

- The first term is the tracking term;
- The second term is the consensus term.

This means that group evaluation is not completed in a one-shot manner, but is a continuously evolving process:

- Tracking external changes on the one hand;
- Forming consensus internally on the other hand.

<p align="center">
  <img src="assets/diagrams/interaction-mechanism.svg" alt="interaction mechanism" width="48%" />
  <img src="assets/diagrams/feedback-system.svg" alt="feedback system" width="48%" />
</p>

<p align="center">
  <img src="assets/diagrams/group-evaluation-system.svg" alt="group evaluation system" width="70%" />
</p>

### 3. Stability analysis

If I only got as far as numerical simulation, at most it could only show that "this model runs under these parameters."  
But I think what is more important is:

**Why is it stable? Under what conditions is it stable? What exactly does this stability mean?**

So I further constructed a Lyapunov function to analyze the stability of the system under a connected communication topology and positive gain parameters.

I think this step is one of the most important parts of the whole course paper.

## Numerical simulation: How it was implemented

In order to observe the performance of the system under different external environments, I set four types of time-varying inputs:

- Oscillatory: periodic fluctuations
- Convergent: there are fluctuations in the beginning, but they gradually tend to be stable
- Divergent: the amplitude gradually increases over time
- Hybrid: different targets adopt different dynamic patterns

The main parameters used in the experiment are:

- Number of targets `N = 10`
- Number of indicators `M = 4`
- Number of evaluators `K = 10`
- Weight `w = [0.3, 0.3, 0.2, 0.2]`
- Indicator types `J = [1, 1, 0, 0]`
- Tracking gain `alpha = 2.0`
- Consensus gain `beta = 1.0`
- Communication topology: ring graph

<p align="center">
  <img src="assets/results/pattern-oscillatory.svg" alt="oscillatory pattern" width="31%" />
  <img src="assets/results/pattern-convergent.svg" alt="convergent pattern" width="31%" />
  <img src="assets/results/pattern-divergent.svg" alt="divergent pattern" width="31%" />
</p>

## Results:

### 1. The system as a whole exhibits a clear tracking + consensus structure

Under different input scenarios, the states of all evaluators move closer to the external input, while at the same time they converge to each other under the effect of consensus.  
This shows that this model is not simply stitching together two mechanisms, but truly forms a unified system behavior.

### 2. Different input patterns change the system trajectories and also change the final ranking

I think this point is very important.  
Although the system as a whole can be stable, different time-varying inputs still shape different state trajectories and steady-state results.

This shows that the dynamic environment affects not only the process, but also the conclusion itself.

### 3. Stability analysis is basically consistent with numerical phenomena

From the Lyapunov quantity and state response, the theoretical analysis and numerical simulation are basically consistent.  

## Result Figures

### Oscillatory input

This group of figures corresponds to an external environment with continuous periodic fluctuations. It can be seen that the system still maintains a clear tracking and consensus structure under fluctuating inputs.

<p align="center">
  <img src="assets/results/oscillatory-input.svg" alt="oscillatory input" width="48%" />
  <img src="assets/results/oscillatory-consensus.svg" alt="oscillatory consensus" width="48%" />
</p>
<p align="center">
  <img src="assets/results/oscillatory-energy.svg" alt="oscillatory energy" width="48%" />
  <img src="assets/results/oscillatory-ranking.svg" alt="oscillatory ranking" width="48%" />
</p>

### Convergent input

This group of figures shows the case where the input disturbance gradually weakens, and the system states correspondingly converge more quickly to a stable structure.

<p align="center">
  <img src="assets/results/convergent-input.svg" alt="convergent input" width="48%" />
  <img src="assets/results/convergent-consensus.svg" alt="convergent consensus" width="48%" />
</p>
<p align="center">
  <img src="assets/results/convergent-energy.svg" alt="convergent energy" width="48%" />
  <img src="assets/results/convergent-ranking.svg" alt="convergent ranking" width="48%" />
</p>

### Divergent input

This group of figures corresponds to an input environment in which the disturbance amplitude gradually increases. It can better reflect the tracking characteristics and ranking sensitivity of the system under strongly time-varying inputs.

<p align="center">
  <img src="assets/results/divergent-input.svg" alt="divergent input" width="48%" />
  <img src="assets/results/divergent-consensus.svg" alt="divergent consensus" width="48%" />
</p>
<p align="center">
  <img src="assets/results/divergent-energy.svg" alt="divergent energy" width="48%" />
  <img src="assets/results/divergent-ranking.svg" alt="divergent ranking" width="48%" />
</p>

### Hybrid input

This group of figures shows the situation where different targets correspond to different dynamic patterns, and it is also closer to the complex system environment as I understand it.

<p align="center">
  <img src="assets/results/hybrid-input.svg" alt="hybrid input" width="48%" />
  <img src="assets/results/hybrid-consensus.svg" alt="hybrid consensus" width="48%" />
</p>
<p align="center">
  <img src="assets/results/hybrid-energy.svg" alt="hybrid energy" width="48%" />
  <img src="assets/results/hybrid-ranking.svg" alt="hybrid ranking" width="48%" />
</p>


## Repository Structure

```text
.
├─ README.md
├─ paper/
│  └─ dynamic-topsis-group-evaluation.pdf
├─ assets/
│  ├─ diagrams/
│  ├─ previews/
│  └─ results/
├─ code/
└─ figure/
```

- `paper/` contains the course paper PDF;
- `assets/` contains the images used in the README;
- `code/` contains the MATLAB simulation code and original results;
- `figure/` keeps the original diagram files.

## How to Reproduce

You can directly view or run the MATLAB scripts in the `code/` directory, for example:

- `code/simulation_disturb_period.m`
- `code/simulation_disturb_en.m`
- `code/simulation_disturb_ep.m`
- `code/simulation_disturb_mixture.m`

They correspond to different types of dynamic input scenarios.

## If continued

If I continue to develop the ideas behind this course paper in the future, I would be more interested in the following directions:

- Introduce adaptive or learning-based weights;
- Study time-varying communication topologies;
- Discuss stability under more general input conditions;
- Put the model into more realistic collaborative decision-making or multi-agent system scenarios.
- Introduce real data

## Final Note

I feel that this idea is not very complete, and there are still many places that can be improved, but it is very interesting.
Feel free to reach out.
