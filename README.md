# Real-Time Trajectory Optimization and Stability Analysis of Reusable Rockets

## Abstract

Reusable rockets require precise, fuel-optimal trajectories for ascent and powered landing. This project presents a MATLAB-based simulation and optimization framework that integrates mathematics from three semesters of Mathematics for Computing. Rocket dynamics are modeled using ODEs, engine thermal behavior using PDE heat equations, and landing stability using eigenvalue/SVD analysis. Trajectories are optimized using convex optimization, gradient–Hessian methods, and Newton's algorithm. Sensor data is filtered using Fourier transforms and Kalman Filtering, while uncertainty is analyzed using Monte Carlo simulations. Additionally, PCA reduces trajectory dimensionality for pattern analysis.

## Project Objectives

1. Model rocket ascent & landing using ODEs
2. Apply PDE heat equations to engine thermal analysis
3. Optimize trajectories using convex optimization
4. Study stability using linear algebra (LU, SVD, Eigenvalues)
5. Reduce dataset dimensionality using PCA
6. Filter sensor noise using Fourier transforms & Kalman filters
7. Run Monte Carlo simulations for uncertainty quantification
8. Implement everything in MATLAB with visual outputs

## Mathematical Foundations

### Semester 1 (22MAT110)
- Linear Algebra (Gaussian elimination, eigenvalues)
- ODE modeling for rocket motion equations
- Monte Carlo for random wind and thrust noise

### Semester 2 (22MAT122)
- LU, QR, SVD for stability & numerical conditioning
- Gradient, Hessian for trajectory optimization
- Convex optimization for fuel-efficient descent
- Fourier transform for filtering noisy thrust/IMU signals

### Semester 3 (22MAT220)
- PDEs for heat equation modeling
- PCA for dimensionality reduction of trajectory datasets
- Multivariate calculus for multi-objective cost functions
- Kalman Filtering for state estimation

## Project Structure

```
├── src/                    # Source code
│   ├── rocket_simulation.m
│   ├── trajectory_optimization.m
│   ├── heat_equation_solver.m
│   ├── kalman_filter.m
│   ├── pca_analysis.m
│   ├── monte_carlo_sim.m
│   └── signal_filtering.m
├── utils/                  # Helper functions
│   ├── rocket_dynamics.m
│   ├── landing_thrust.m
│   └── plot_results.m
├── results/                # Output plots and data
├── docs/                   # Documentation
└── main.m                  # Main execution script
```

## Usage

Run the main simulation:
```matlab
main
```

Individual modules can be run separately from the `src/` directory.

## Results

The simulation generates:
- Height-time curves
- Velocity-time curves
- Optimal thrust profiles
- PCA trajectory projections
- Heat distribution visualizations
- Monte Carlo landing accuracy plots
- Eigenvalue stability graphs
- FFT signal filtering plots
- Kalman filtered vs raw sensor data

## References

- Mathematics for Computing (22MAT110, 22MAT122, 22MAT220)
- Convex Optimization - Boyd & Vandenberghe
- Rocket Propulsion Elements - Sutton & Biblarz
