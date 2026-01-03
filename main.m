%% Real-Time Trajectory Optimization and Stability Analysis of Reusable Rockets
% Main execution script
% Integrates all mathematical concepts from 3 semesters

clear; close all; clc;

fprintf('=== Reusable Rocket Trajectory Optimization ===\n\n');

%% 1. Rocket Dynamics Simulation (ODE)
fprintf('1. Running ODE-based rocket dynamics simulation...\n');
addpath('src', 'utils');
[T_sim, X_sim, thrust_profile] = rocket_simulation();
fprintf('   ✓ Simulation complete\n\n');

%% 2. Trajectory Optimization (Convex Optimization)
fprintf('2. Optimizing landing trajectory...\n');
[optimal_thrust, cost_history] = trajectory_optimization();
fprintf('   ✓ Optimization converged\n\n');

%% 3. Engine Heat Analysis (PDE)
fprintf('3. Solving heat equation for engine thermal analysis...\n');
[T_heat, x_grid, t_grid] = heat_equation_solver();
fprintf('   ✓ PDE solution computed\n\n');

%% 4. Stability Analysis (SVD & Eigenvalues)
fprintf('4. Performing stability analysis...\n');
[eigenvalues, singular_values, stability_margin] = stability_analysis(X_sim);
fprintf('   ✓ System stability: %.2f\n\n', stability_margin);

%% 5. PCA Dimensionality Reduction
fprintf('5. Running PCA on trajectory data...\n');
[Z_pca, explained_var] = pca_analysis(X_sim);
fprintf('   ✓ Variance explained: %.1f%%\n\n', sum(explained_var(1:2)));

%% 6. Signal Filtering (Fourier Transform)
fprintf('6. Filtering sensor noise using FFT...\n');
[filtered_signal, noisy_signal] = signal_filtering(thrust_profile);
fprintf('   ✓ Signal filtered\n\n');

%% 7. Kalman Filter for State Estimation
fprintf('7. Applying Kalman filter...\n');
[x_filtered, x_measured] = kalman_filter(X_sim, T_sim);
fprintf('   ✓ State estimation complete\n\n');

%% 8. Monte Carlo Uncertainty Analysis
fprintf('8. Running Monte Carlo simulations...\n');
[landing_errors, success_rate] = monte_carlo_sim(1000);
fprintf('   ✓ Success rate: %.1f%%\n\n', success_rate*100);

%% Generate Summary Report
fprintf('=== Simulation Complete ===\n');
fprintf('All results saved to results/ directory\n');
fprintf('Check individual plots for detailed analysis\n');
