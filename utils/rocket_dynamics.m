function dx = rocket_dynamics(t, x, m, g, Cd, A, rho)
% ROCKET_DYNAMICS Computes rocket state derivatives
%
% State vector: x = [height; velocity]
% Dynamics: m*dv/dt = T(t) - m*g - D(v)
%           dh/dt = v

    h = x(1);
    v = x(2);
    
    % Drag force
    D = 0.5 * rho * Cd * A * v * abs(v);
    
    % Thrust profile
    T = landing_thrust(t);
    
    % State derivatives
    dh = v;
    dv = (T - m*g - D) / m;
    
    dx = [dh; dv];
end
