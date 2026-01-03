%% Test Script - Verify All Components Work
% Run this before final submission to ensure everything works

clear; close all; clc;

fprintf('╔════════════════════════════════════════════════════════════╗\n');
fprintf('║  TESTING REUSABLE ROCKET PROJECT - ALL COMPONENTS         ║\n');
fprintf('╚════════════════════════════════════════════════════════════╝\n\n');

% Add paths
addpath('src', 'utils');

% Create results directory if it doesn't exist
if ~exist('results', 'dir')
    mkdir('results');
    fprintf('✓ Created results directory\n');
end

test_results = struct();
total_tests = 8;
passed_tests = 0;

%% Test 1: Rocket Simulation
fprintf('\n[1/8] Testing Rocket Simulation (ODE)...\n');
try
    [T, X, thrust] = rocket_simulation();
    assert(~isempty(T) && ~isempty(X), 'Empty output');
    assert(size(X,2) == 2, 'Wrong state dimension');
    test_results.rocket_sim = 'PASS';
    passed_tests = passed_tests + 1;
    fprintf('      ✓ PASSED\n');
catch ME
    test_results.rocket_sim = 'FAIL';
    fprintf('      ✗ FAILED: %s\n', ME.message);
end

%% Test 2: Trajectory Optimization
fprintf('[2/8] Testing Trajectory Optimization...\n');
try
    [opt_thrust, cost] = trajectory_optimization();
    assert(~isempty(opt_thrust), 'Empty thrust');
    assert(cost(end) < cost(1), 'No optimization');
    test_results.optimization = 'PASS';
    passed_tests = passed_tests + 1;
    fprintf('      ✓ PASSED\n');
catch ME
    test_results.optimization = 'FAIL';
    fprintf('      ✗ FAILED: %s\n', ME.message);
end

%% Test 3: Heat Equation
fprintf('[3/8] Testing Heat Equation Solver (PDE)...\n');
try
    [T_heat, x_grid, t_grid] = heat_equation_solver();
    assert(~isempty(T_heat), 'Empty solution');
    test_results.heat_eq = 'PASS';
    passed_tests = passed_tests + 1;
    fprintf('      ✓ PASSED\n');
catch ME
    test_results.heat_eq = 'FAIL';
    fprintf('      ✗ FAILED: %s\n', ME.message);
end

%% Test 4: Stability Analysis
fprintf('[4/8] Testing Stability Analysis...\n');
try
    X_test = randn(100, 2);
    [eigs, svd_vals, margin] = stability_analysis(X_test);
    assert(~isempty(eigs), 'Empty eigenvalues');
    test_results.stability = 'PASS';
    passed_tests = passed_tests + 1;
    fprintf('      ✓ PASSED\n');
catch ME
    test_results.stability = 'FAIL';
    fprintf('      ✗ FAILED: %s\n', ME.message);
end

%% Test 5: PCA Analysis
fprintf('[5/8] Testing PCA Analysis...\n');
try
    X_test = randn(100, 2);
    [Z, var_exp] = pca_analysis(X_test);
    assert(~isempty(Z), 'Empty projection');
    test_results.pca = 'PASS';
    passed_tests = passed_tests + 1;
    fprintf('      ✓ PASSED\n');
catch ME
    test_results.pca = 'FAIL';
    fprintf('      ✗ FAILED: %s\n', ME.message);
end

%% Test 6: Signal Filtering
fprintf('[6/8] Testing Signal Filtering (FFT)...\n');
try
    signal_test = randn(100, 1);
    [filt, noisy] = signal_filtering(signal_test);
    assert(~isempty(filt), 'Empty filtered signal');
    test_results.filtering = 'PASS';
    passed_tests = passed_tests + 1;
    fprintf('      ✓ PASSED\n');
catch ME
    test_results.filtering = 'FAIL';
    fprintf('      ✗ FAILED: %s\n', ME.message);
end

%% Test 7: Kalman Filter
fprintf('[7/8] Testing Kalman Filter...\n');
try
    X_test = randn(50, 2);
    T_test = linspace(0, 10, 50)';
    [x_filt, x_meas] = kalman_filter(X_test, T_test);
    assert(~isempty(x_filt), 'Empty filtered state');
    test_results.kalman = 'PASS';
    passed_tests = passed_tests + 1;
    fprintf('      ✓ PASSED\n');
catch ME
    test_results.kalman = 'FAIL';
    fprintf('      ✗ FAILED: %s\n', ME.message);
end

%% Test 8: Monte Carlo Simulation
fprintf('[8/8] Testing Monte Carlo Simulation...\n');
try
    [errors, success] = monte_carlo_sim(100);
    assert(~isempty(errors), 'Empty errors');
    assert(success >= 0 && success <= 1, 'Invalid success rate');
    test_results.monte_carlo = 'PASS';
    passed_tests = passed_tests + 1;
    fprintf('      ✓ PASSED\n');
catch ME
    test_results.monte_carlo = 'FAIL';
    fprintf('      ✗ FAILED: %s\n', ME.message);
end

%% Summary
fprintf('\n╔════════════════════════════════════════════════════════════╗\n');
fprintf('║  TEST SUMMARY                                              ║\n');
fprintf('╚════════════════════════════════════════════════════════════╝\n\n');
fprintf('Tests Passed: %d/%d\n', passed_tests, total_tests);
fprintf('Success Rate: %.1f%%\n\n', (passed_tests/total_tests)*100);

if passed_tests == total_tests
    fprintf('🎉 ALL TESTS PASSED! Project is ready for submission.\n\n');
else
    fprintf('⚠️  Some tests failed. Please review the errors above.\n\n');
end

% Display test results
fprintf('Detailed Results:\n');
fprintf('  Rocket Simulation:       %s\n', test_results.rocket_sim);
fprintf('  Trajectory Optimization: %s\n', test_results.optimization);
fprintf('  Heat Equation:           %s\n', test_results.heat_eq);
fprintf('  Stability Analysis:      %s\n', test_results.stability);
fprintf('  PCA Analysis:            %s\n', test_results.pca);
fprintf('  Signal Filtering:        %s\n', test_results.filtering);
fprintf('  Kalman Filter:           %s\n', test_results.kalman);
fprintf('  Monte Carlo:             %s\n', test_results.monte_carlo);

fprintf('\n✓ All result plots saved to results/ directory\n');
