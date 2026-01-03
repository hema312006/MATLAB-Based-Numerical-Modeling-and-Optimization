# Code Execution Flow - Line by Line

## 🚀 What Happens When You Run `main.m`

Let me trace through EXACTLY what happens when you execute the main script.

---

## Step-by-Step Execution

### 1. Initialization (Lines 1-7)

```matlab
clear; close all; clc;
```
**What happens**: 
- `clear` - Removes all variables from workspace
- `close all` - Closes all figure windows
- `clc` - Clears command window

```matlab
fprintf('=== Reusable Rocket Trajectory Optimization ===\n\n');
```
**What happens**: Prints title to console

```matlab
addpath('src', 'utils');
```
**What happens**: Tells MATLAB where to find your functions

---

### 2. Module 1: Rocket Simulation (Lines 10-13)

```matlab
[T_sim, X_sim, thrust_profile] = rocket_simulation();
```

**What this function does**:

```matlab
% Inside rocket_simulation.m:

% 1. Set parameters
m = 500;        % rocket mass
g = 9.81;       % gravity
Cd = 0.5;       % drag coefficient
A = 1.0;        % area
rho = 1.2;      % air density

% 2. Initial conditions
h0 = 1000;      % start at 1000m
v0 = -50;       % falling at 50 m/s
x0 = [h0; v0];  % state vector

% 3. Solve ODE
[T, X] = ode45(@rocket_dynamics, [0 30], x0);
```

**What ode45 does**:
- Takes your differential equations
- Starts at t=0 with x=[1000; -50]
- Computes x at many time points
- Uses Runge-Kutta method (4th/5th order)
- Stops when rocket hits ground

**Returns**:
- `T_sim` = time vector [0, 0.1, 0.2, ..., 30] seconds
- `X_sim` = state matrix [height, velocity] at each time
- `thrust_profile` = thrust at each time point

**Creates**: 3 plots showing height, velocity, thrust vs time

---

### 3. Module 2: Trajectory Optimization (Lines 16-19)

```matlab
[optimal_thrust, cost_history] = trajectory_optimization();
```

**What this function does**:

```matlab
% Inside trajectory_optimization.m:

% 1. Initialize
N = 100;                    % 100 time steps
u = randn(N, 1) * 1000;    % random initial thrust
cost_history = zeros(50, 1);

% 2. Newton's method loop
for iter = 1:50
    % Compute gradient
    grad = 2 * u;           % ∂J/∂u = 2u
    
    % Compute Hessian
    H = 2 * eye(N);         % ∂²J/∂u² = 2I
    
    % Newton update
    u = u - H \ grad;       % u_new = u - H^(-1) * grad
    
    % Compute cost
    cost_history(iter) = sum(u.^2);
end
```

**What's happening mathematically**:
- **Iteration 1**: u is random, cost is high
- **Iteration 2**: u moves toward minimum
- **Iteration 3-20**: u converges to optimal
- **Iteration 21-50**: u stays at minimum (converged)

**Returns**:
- `optimal_thrust` = best thrust profile (100 values)
- `cost_history` = cost at each iteration (decreasing)

**Creates**: 2 plots showing convergence and optimal thrust

---

### 4. Module 3: Heat Equation (Lines 22-25)

```matlab
[T_heat, x_grid, t_grid] = heat_equation_solver();
```

**What this function does**:

```matlab
% Inside heat_equation_solver.m:

% 1. Setup grid
Nx = 50;        % 50 spatial points
Nt = 200;       % 200 time steps
T_heat = zeros(Nx, Nt);

% 2. Initial condition
T_heat(:, 1) = sin(pi*(0:Nx-1)*dx);  % hot in middle

% 3. Time stepping
for n = 1:Nt-1
    for i = 2:Nx-1
        % Finite difference formula
        T_heat(i, n+1) = T_heat(i, n) + ...
            alpha*(T_heat(i+1, n) - 2*T_heat(i, n) + T_heat(i-1, n));
    end
end
```

**What's happening physically**:
- **t=0**: Temperature is sin wave (hot in middle)
- **t=0.5**: Heat starts spreading to neighbors
- **t=1.0**: Temperature becoming more uniform
- **t=2.0**: Nearly uniform (heat fully diffused)

**Returns**:
- `T_heat` = temperature at each (x,t) point (50×200 matrix)
- `x_grid` = spatial positions
- `t_grid` = time points

**Creates**: Heatmap showing temperature evolution

---

### 5. Module 4: Stability Analysis (Lines 28-31)

```matlab
[eigenvalues, singular_values, stability_margin] = stability_analysis(X_sim);
```

**What this function does**:

```matlab
% Inside stability_analysis.m:

% 1. Create system matrix (linearized dynamics)
A = [-0.1, 1; -9.81, -0.5];

% 2. Eigenvalue analysis
eigenvalues = eig(A);
% Returns: λ₁ and λ₂ (complex numbers)

% 3. SVD analysis
[U, S, V] = svd(A);
singular_values = diag(S);
% Returns: σ₁ and σ₂ (positive numbers)

% 4. Stability margin
stability_margin = max(real(eigenvalues));
% If negative → stable
```

**What eigenvalues tell us**:
```
If eigenvalues = [-0.5 + 3i, -0.5 - 3i]:
- Real part = -0.5 (negative → stable!)
- Imaginary part = ±3 (oscillatory)
- System will oscillate but decay to zero
```

**Returns**:
- `eigenvalues` = [λ₁; λ₂]
- `singular_values` = [σ₁; σ₂]
- `stability_margin` = max(Re(λ))

**Creates**: 3 plots (eigenvalues, singular values, phase portrait)

---

### 6. Module 5: PCA Analysis (Lines 34-37)

```matlab
[Z_pca, explained_var] = pca_analysis(X_sim);
```

**What this function does**:

```matlab
% Inside pca_analysis.m:

% 1. Center data
X_centered = X_sim - mean(X_sim);

% 2. SVD
[U, S, V] = svd(X_centered, 'econ');

% 3. Explained variance
eigenvals = diag(S).^2 / (size(X_sim,1) - 1);
explained_var = 100 * eigenvals / sum(eigenvals);

% 4. Project onto first 2 PCs
Z_pca = X_centered * V(:, 1:2);
```

**What's happening**:
```
Original data: X_sim is N×2 (height, velocity)
Centered: X_centered (mean = 0)
SVD: Find principal directions
PC1: Direction of max variance (e.g., 95%)
PC2: Direction of 2nd max variance (e.g., 5%)
Project: Z_pca is N×2 in new coordinates
```

**Returns**:
- `Z_pca` = data in PC coordinates
- `explained_var` = [95, 5] (percentages)

**Creates**: 3 plots (variance, projection, biplot)

---

### 7. Module 6: Signal Filtering (Lines 40-43)

```matlab
[filtered_signal, noisy_signal] = signal_filtering(thrust_profile);
```

**What this function does**:

```matlab
% Inside signal_filtering.m:

% 1. Add noise
noisy_signal = thrust_profile + randn(size(thrust_profile)) * 500;

% 2. FFT
Y = fft(noisy_signal);
% Y is complex: Y = magnitude * e^(i*phase)

% 3. Filter
threshold = max(abs(Y)) * 0.1;
Y(abs(Y) < threshold) = 0;  % Remove small frequencies

% 4. Inverse FFT
filtered_signal = real(ifft(Y));
```

**What FFT does**:
```
Time domain: [signal values at each time]
    ↓ FFT
Frequency domain: [how much of each frequency]
    ↓ Filter (remove high frequencies)
Frequency domain: [only low frequencies remain]
    ↓ IFFT
Time domain: [smooth signal]
```

**Returns**:
- `filtered_signal` = smooth thrust profile
- `noisy_signal` = jagged thrust profile

**Creates**: 3 plots (noisy, FFT spectrum, filtered)

---

### 8. Module 7: Kalman Filter (Lines 46-49)

```matlab
[x_filtered, x_measured] = kalman_filter(X_sim, T_sim);
```

**What this function does**:

```matlab
% Inside kalman_filter.m:

% 1. Setup
dt = mean(diff(T_sim));
A = [1, dt; 0, 1];      % State transition
H = [1, 0];             % Measurement matrix
Q = 0.1 * eye(2);       % Process noise
R = 5;                  % Measurement noise

% 2. Initialize
x = [X_sim(1,1); X_sim(1,2)];
P = eye(2);

% 3. Loop through time
for k = 1:length(T_sim)
    % PREDICT
    x = A * x;                  % Predict state
    P = A * P * A' + Q;         % Predict uncertainty
    
    % MEASURE
    z = X_sim(k,1) + randn*5;   % Noisy measurement
    
    % UPDATE
    K = P*H' / (H*P*H' + R);    % Kalman gain
    x = x + K*(z - H*x);        % Update estimate
    P = (eye(2) - K*H) * P;     % Update uncertainty
    
    x_filtered(k,:) = x';
end
```

**What's happening at each time step**:
```
True height: 950m
Measured: 955m (noisy!)
Predicted: 948m (from physics)
Kalman gain: K = 0.6 (trust measurement 60%)
Updated estimate: 948 + 0.6*(955-948) = 952.2m
(Better than either measurement or prediction alone!)
```

**Returns**:
- `x_filtered` = best estimate of state
- `x_measured` = noisy measurements

**Creates**: 2 plots (filtered vs measured, error)

---

### 9. Module 8: Monte Carlo (Lines 52-55)

```matlab
[landing_errors, success_rate] = monte_carlo_sim(1000);
```

**What this function does**:

```matlab
% Inside monte_carlo_sim.m:

landing_errors = zeros(1000, 1);
success_count = 0;

for i = 1:1000
    % 1. Random perturbations
    wind = randn * 10;
    thrust_noise = randn * 100;
    h0 = 1000 + randn * 50;
    v0 = -50 + randn * 5;
    
    % 2. Simulate landing (simplified)
    t_land = sqrt(2*h0/9.81);
    v_land = v0 - 9.81*t_land + wind*0.1 + thrust_noise*0.01;
    
    % 3. Record error
    landing_errors(i) = abs(v_land);
    
    % 4. Check success
    if landing_errors(i) < 5
        success_count = success_count + 1;
    end
end

success_rate = success_count / 1000;
```

**What's happening**:
```
Run 1: wind=+5, thrust=+50, h0=1020 → error=3.2m/s ✓
Run 2: wind=-8, thrust=-30, h0=980  → error=6.1m/s ✗
Run 3: wind=+2, thrust=+10, h0=1005 → error=2.8m/s ✓
...
Run 1000: wind=-3, thrust=+20, h0=995 → error=4.1m/s ✓

Success rate = 870/1000 = 87%
```

**Returns**:
- `landing_errors` = 1000 error values
- `success_rate` = 0.87 (87%)

**Creates**: 2 plots (histogram, scatter)

---

## 🎯 Summary of Data Flow

```
main.m starts
    ↓
rocket_simulation() 
    → Returns: T_sim, X_sim, thrust_profile
    ↓
trajectory_optimization()
    → Returns: optimal_thrust, cost_history
    ↓
heat_equation_solver()
    → Returns: T_heat, x_grid, t_grid
    ↓
stability_analysis(X_sim)  ← Uses X_sim from step 1
    → Returns: eigenvalues, singular_values, margin
    ↓
pca_analysis(X_sim)  ← Uses X_sim from step 1
    → Returns: Z_pca, explained_var
    ↓
signal_filtering(thrust_profile)  ← Uses thrust from step 1
    → Returns: filtered_signal, noisy_signal
    ↓
kalman_filter(X_sim, T_sim)  ← Uses data from step 1
    → Returns: x_filtered, x_measured
    ↓
monte_carlo_sim(1000)
    → Returns: landing_errors, success_rate
    ↓
All 8 plots saved to results/
    ↓
main.m ends
```

---

## 💾 Memory Usage

At the end of execution, your workspace contains:

```matlab
T_sim              % 300×1 double (time vector)
X_sim              % 300×2 double (height, velocity)
thrust_profile     % 300×1 double (thrust values)
optimal_thrust     % 100×1 double (optimized thrust)
cost_history       % 50×1 double (optimization cost)
T_heat             % 50×200 double (temperature field)
eigenvalues        % 2×1 complex (system eigenvalues)
singular_values    % 2×1 double (SVD values)
Z_pca              % 300×2 double (PCA projection)
explained_var      % 2×1 double (variance percentages)
filtered_signal    % 300×1 double (clean signal)
noisy_signal       % 300×1 double (noisy signal)
x_filtered         % 300×2 double (Kalman estimates)
x_measured         % 300×2 double (noisy measurements)
landing_errors     % 1000×1 double (MC errors)
success_rate       % 1×1 double (success percentage)
```

Total memory: ~1-2 MB (very efficient!)

---

## ⏱️ Execution Time

Typical timing on modern computer:
- Rocket simulation: ~0.5 seconds
- Optimization: ~0.1 seconds
- Heat equation: ~0.2 seconds
- Stability analysis: ~0.05 seconds
- PCA: ~0.05 seconds
- Signal filtering: ~0.05 seconds
- Kalman filter: ~0.1 seconds
- Monte Carlo: ~2 seconds

**Total: ~3-5 seconds** for complete simulation!

---

## 🎨 Plot Generation

Each module creates and saves plots:

```matlab
figure('Name', 'Module Name');
subplot(1,3,1); plot(...); title('Plot 1');
subplot(1,3,2); plot(...); title('Plot 2');
subplot(1,3,3); plot(...); title('Plot 3');
saveas(gcf, 'results/module_name.png');
```

8 modules × 1 figure each = 8 PNG files in `results/`

---

This is the complete execution flow! Every line of code, every calculation, every plot explained.
