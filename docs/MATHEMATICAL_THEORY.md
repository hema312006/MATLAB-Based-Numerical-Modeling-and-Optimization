# Mathematical Theory and Formulations

## 1. Rocket Dynamics (ODE Model)

### Governing Equations
The vertical motion of a rocket is described by:

```
m·dv/dt = T(t) - mg - D(v)
dh/dt = v
```

Where:
- m = rocket mass (kg)
- v = velocity (m/s)
- h = height (m)
- T(t) = thrust force (N)
- g = gravitational acceleration (9.81 m/s²)
- D(v) = drag force (N)

### Drag Model
```
D = (1/2)·ρ·Cd·A·v²
```

Where:
- ρ = air density (kg/m³)
- Cd = drag coefficient
- A = cross-sectional area (m²)

### State Space Representation
```
x = [h, v]ᵀ
ẋ = f(x,t)
```

## 2. Trajectory Optimization (Convex Optimization)

### Objective Function
Minimize fuel consumption:
```
J = ∫₀ᵀ |T(t)| dt
```

Discretized quadratic form:
```
J = Σ uₖ²
```

### Gradient and Hessian
```
∇J = 2u
H = 2I
```

### Newton's Method Update
```
uₖ₊₁ = uₖ - H⁻¹·∇J
```

## 3. Heat Equation (PDE)

### 1D Heat Equation
```
∂T/∂t = k·∂²T/∂x²
```

Where:
- T = temperature
- k = thermal diffusivity
- x = spatial coordinate
- t = time

### Finite Difference Scheme
```
Tᵢⁿ⁺¹ = Tᵢⁿ + α(Tᵢ₊₁ⁿ - 2Tᵢⁿ + Tᵢ₋₁ⁿ)
```

Where α = k·Δt/(Δx)²

## 4. Stability Analysis (Linear Algebra)

### Linearized System
```
dx/dt = A·x
```

### Eigenvalue Analysis
System is stable if all eigenvalues have negative real parts:
```
Re(λᵢ) < 0 for all i
```

### Singular Value Decomposition
```
A = U·Σ·Vᵀ
```

Small singular values indicate numerical instability.

## 5. Principal Component Analysis (PCA)

### SVD for PCA
```
X = U·Σ·Vᵀ
```

Principal components are columns of V.

### Dimensionality Reduction
```
Z = X·V(:,1:k)
```

Projects data onto first k principal components.

### Explained Variance
```
Variance explained = λᵢ / Σλⱼ
```

## 6. Kalman Filter

### Prediction Step
```
x̂ₖ₊₁ = A·x̂ₖ + B·uₖ
Pₖ₊₁ = A·Pₖ·Aᵀ + Q
```

### Update Step
```
K = P·Hᵀ·(H·P·Hᵀ + R)⁻¹
x̂ = x̂ + K·(z - H·x̂)
P = (I - K·H)·P
```

Where:
- x̂ = state estimate
- P = error covariance
- K = Kalman gain
- Q = process noise covariance
- R = measurement noise covariance

## 7. Fourier Transform (Signal Filtering)

### FFT
```
Y = FFT(signal)
```

### Filtering
```
Y(|Y| < threshold) = 0
```

### Inverse FFT
```
filtered = IFFT(Y)
```

## 8. Monte Carlo Simulation

### Random Perturbations
```
w ~ N(0, σ²)
```

Run N simulations with random wind, thrust noise, and initial conditions.

### Statistical Analysis
- Mean landing error
- Standard deviation
- Success rate (error < threshold)
