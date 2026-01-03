# Semester-wise Mathematical Concept Mapping

## Semester 1: 22MAT110 - Foundations

### Linear Algebra
- **Gaussian Elimination**: Used in solving linear systems for trajectory optimization
- **Eigenvalues & Eigenvectors**: Stability analysis of linearized rocket dynamics
- **Matrix Operations**: State space representation and transformations

### Ordinary Differential Equations
- **First-order ODEs**: Rocket velocity equation
- **Second-order ODEs**: Position dynamics
- **Numerical Integration**: ode45 solver for trajectory simulation
- **Initial Value Problems**: Launch and landing scenarios

### Probability & Statistics
- **Normal Distribution**: Modeling sensor noise and wind perturbations
- **Monte Carlo Methods**: Uncertainty quantification with 1000+ simulations
- **Statistical Analysis**: Landing error distribution and success rates

**Implementation Files:**
- `src/rocket_simulation.m` - ODE modeling
- `src/monte_carlo_sim.m` - Monte Carlo analysis

---

## Semester 2: 22MAT122 - Advanced Methods

### Matrix Decompositions
- **LU Decomposition**: Efficient solution of linear systems
- **QR Decomposition**: Orthogonalization in optimization
- **SVD (Singular Value Decomposition)**: 
  - Stability analysis
  - Numerical conditioning assessment
  - Data compression

### Optimization Theory
- **Gradient Methods**: First-order optimization
- **Hessian Matrix**: Second-order curvature information
- **Newton's Method**: Fast convergence for trajectory optimization
- **Convex Optimization**: Fuel minimization with constraints

### Signal Processing
- **Fourier Transform**: Frequency domain analysis
- **FFT Algorithm**: Fast computation for real-time filtering
- **Frequency Filtering**: Noise removal from thrust and IMU signals
- **Spectral Analysis**: Identifying dominant frequencies

**Implementation Files:**
- `src/trajectory_optimization.m` - Gradient/Hessian/Newton
- `src/stability_analysis.m` - SVD and eigenvalues
- `src/signal_filtering.m` - FFT filtering

---

## Semester 3: 22MAT220 - Applied Mathematics

### Partial Differential Equations
- **Heat Equation**: ∂T/∂t = k·∂²T/∂x²
- **Finite Difference Methods**: Discretization schemes
- **Boundary Conditions**: Engine thermal constraints
- **Stability Analysis**: CFL condition for numerical stability

### Dimensionality Reduction
- **Principal Component Analysis (PCA)**:
  - Trajectory data compression
  - Pattern recognition in flight paths
  - Variance analysis
- **SVD for PCA**: Efficient computation of principal components

### Multivariate Calculus
- **Partial Derivatives**: Multi-objective cost functions
- **Gradient Vectors**: Optimization in multiple dimensions
- **Jacobian Matrix**: Linearization of nonlinear dynamics

### State Estimation
- **Kalman Filter**:
  - Prediction step: State propagation
  - Update step: Measurement fusion
  - Covariance matrices: Uncertainty quantification
- **Sensor Fusion**: Combining multiple noisy measurements

**Implementation Files:**
- `src/heat_equation_solver.m` - PDE solver
- `src/pca_analysis.m` - Dimensionality reduction
- `src/kalman_filter.m` - State estimation

---

## Integration Summary

| Concept | Semester | Application | File |
|---------|----------|-------------|------|
| ODE Modeling | 1 | Rocket dynamics | rocket_simulation.m |
| Monte Carlo | 1 | Uncertainty analysis | monte_carlo_sim.m |
| Eigenvalues | 1, 2 | Stability analysis | stability_analysis.m |
| SVD | 2, 3 | Stability & PCA | stability_analysis.m, pca_analysis.m |
| Gradient/Hessian | 2 | Optimization | trajectory_optimization.m |
| Convex Optimization | 2 | Fuel minimization | trajectory_optimization.m |
| Fourier Transform | 2 | Signal filtering | signal_filtering.m |
| PDEs | 3 | Heat equation | heat_equation_solver.m |
| PCA | 3 | Data reduction | pca_analysis.m |
| Kalman Filter | 3 | State estimation | kalman_filter.m |

---

## Mathematical Rigor

Each implementation includes:
1. **Theoretical Foundation**: Mathematical equations and derivations
2. **Numerical Methods**: Discretization and approximation schemes
3. **Convergence Analysis**: Stability and accuracy considerations
4. **Validation**: Comparison with analytical solutions where possible
5. **Visualization**: Plots demonstrating mathematical concepts

This comprehensive mapping ensures all course objectives are met through practical engineering applications.
