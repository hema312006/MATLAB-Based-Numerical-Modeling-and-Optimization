# Quick Start Guide

## Prerequisites
- MATLAB R2019b or later
- No additional toolboxes required (uses base MATLAB only)

## Installation

1. Clone or download this repository
2. Open MATLAB and navigate to the project directory

## Running the Simulation

### Option 1: Run Complete Simulation
```matlab
main
```

This executes all modules and generates all plots in the `results/` directory.

### Option 2: Run Individual Modules

```matlab
% Rocket dynamics only
[T, X, thrust] = rocket_simulation();

% Trajectory optimization only
[optimal_thrust, cost] = trajectory_optimization();

% Heat equation only
[T_heat, x, t] = heat_equation_solver();

% Stability analysis only
[eigs, svd_vals, margin] = stability_analysis(X);

% PCA analysis only
[Z, var_explained] = pca_analysis(X);

% Signal filtering only
[filtered, noisy] = signal_filtering(thrust);

% Kalman filter only
[x_filt, x_meas] = kalman_filter(X, T);

% Monte Carlo simulation only
[errors, success_rate] = monte_carlo_sim(1000);
```

## Expected Output

All plots are saved to `results/` directory:
- `rocket_dynamics.png` - Height, velocity, thrust vs time
- `trajectory_optimization.png` - Optimization convergence
- `heat_distribution.png` - Engine temperature over time
- `stability_analysis.png` - Eigenvalues and phase portrait
- `pca_analysis.png` - Principal component analysis
- `signal_filtering.png` - FFT-based noise filtering
- `kalman_filter.png` - State estimation results
- `monte_carlo.png` - Landing error distribution

## Customization

Edit parameters in individual function files or create a config file.

## Troubleshooting

If you encounter errors, ensure:
- MATLAB path includes `src/` and `utils/` directories
- `results/` directory exists (created automatically)
- No conflicting function names in your MATLAB path
