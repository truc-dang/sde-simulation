# sde-simulation
Numerical simulation of stochastic differential equations (SDEs) using Monte Carlo methods in MATLAB.



## Project Contents

### 1. Brownian Motion

Brownian motion is simulated using independent Gaussian increments. Monte Carlo methods are then used to estimate the expectation of a Brownian motion functional and compare the numerical results with its analytical expectation.

- [Example 1: Brownian motion](01-brownian-motion/brownian_motion.m)
- [Example 2: Monte Carlo estimation of expectation](01-brownian-motion/brownian_motion_expectation.m)

### 2. Stochastic Integrals

Numerical approximation and comparison of the Itô and Stratonovich integrals using left-endpoint and midpoint rules, respectively.

- [Stochastic integrals](02-stochastic-integrals/stochastic_integrals.m)

### 3. Euler-Maruyama Method

The Euler-Maruyama method extends the deterministic Euler method to stochastic differential equations. This example solves a linear SDE and compares the numerical approximation with its exact solution.

- [Euler-Maruyama approximation](03-euler-maruyama/euler_maruyama.m)

### 4. Strong and Weak Convergence

Monte Carlo experiments investigate the strong and weak convergence of the Euler-Maruyama method and the strong convergence of the Milstein method. Numerical convergence rates are compared with their theoretical orders.

- [Convergence analysis of numerical methods](04-strong-weak-convergence-em-method/convergence_analysis.m)

### 5. Milstein Method

The Milstein method extends the Euler-Maruyama method by adding a stochastic correction term, increasing the strong convergence order from 1/2 to 1 under appropriate assumptions.

- [Milstein approximation](05-milstein-method/milstein_method.m)
- [Strong convergence analysis](04-strong-weak-convergence-em-method/convergence_analysis.m)

### 6. Linear Stability

This section investigates the mean-square and asymptotic stability of the Euler-Maruyama method. Numerical experiments illustrate how the step size affects the long-time behavior of numerical solutions.

- [Mean-square and asymptotic stability](06-linear-stability/euler_maruyama_stability.m)


## Project Report

The full report presents the mathematical background, numerical methods, convergence analysis, stability theory, and numerical experiments discussed in this project.

[Report](report/sdes-simulation.pdf)

## References

- Higham, D. J. (2001). An Algorithmic Introduction to Numerical Simulation of Stochastic Differential Equations. *SIAM Review*, 43(3), 525–546. [DOI](https://doi.org/10.1137/S0036144500378302)

- Arnold, L. (1974). *Stochastic Differential Equations: Theory and Applications*. Wiley.

- Higham, D. J. (2000). Mean-Square and Asymptotic Stability of the Stochastic Theta Method. *SIAM Journal on Numerical Analysis*, 38(3), 753–769. [DOI](https://doi.org/10.1137/S003614299834736X)

- Kloeden, P. E., & Platen, E. (1999). *Numerical Solution of Stochastic Differential Equations*. Springer.

## Acknowledgments

The numerical experiments follow the examples presented in Higham (2001), with MATLAB scripts adapted and organized for this project.

## Author

**Huynh Loc, Truc Dang**
