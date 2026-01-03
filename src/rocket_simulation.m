function [T, X, thrust_profile] = rocket_simulation()
% ROCKET_SIMULATION Simulates rocket ascent and powered landing using ODEs
% 
% Mathematical Model (Semester 1 - ODE):
%   m*dv/dt = T(t) - m*g - D(v)
%   dh/dt = v
%   D = 0.5 * rho * Cd * A * v^2
%
% Returns:
%   T - Time vector
%   X - State matrix [height, velocity]
%   thrust_profile - Thrust as function of time

    % Rocket parameters
    m = 500;        % mass (kg)
    g = 9.81;       % gravity (m/s^2)
    Cd = 0.5;       % drag coefficient
    A = 1.0;        % cross-sectional area (m^2)
    rho = 1.2;      % air density (kg/m^3)
    
    % Initial conditions
    h0 = 1000;      % initial height (m)
    v0 = -50;       % initial velocity (m/s, descending)
    x0 = [h0; v0];
    
    % Time span
    tspan = [0 30];
    
    % Solve ODE
    options = odeset('Events', @ground_event);
    [T, X] = ode45(@(t,x) rocket_dynamics(t, x, m, g, Cd, A, rho), tspan, x0, options);
    
    % Generate thrust profile
    thrust_profile = arrayfun(@(t) landing_thrust(t), T);
    
    % Plot results
    figure('Name', 'Rocket Dynamics', 'Position', [100 100 1200 400]);
    
    subplot(1,3,1);
    plot(T, X(:,1), 'b-', 'LineWidth', 2);
    xlabel('Time (s)'); ylabel('Height (m)');
    title('Height vs Time');
    grid on;
    
    subplot(1,3,2);
    plot(T, X(:,2), 'r-', 'LineWidth', 2);
    xlabel('Time (s)'); ylabel('Velocity (m/s)');
    title('Velocity vs Time');
    grid on;
    
    subplot(1,3,3);
    plot(T, thrust_profile, 'g-', 'LineWidth', 2);
    xlabel('Time (s)'); ylabel('Thrust (N)');
    title('Thrust Profile');
    grid on;
    
    saveas(gcf, 'results/rocket_dynamics.png');
end

function [value, isterminal, direction] = ground_event(t, x)
    % Event function to stop simulation at ground contact
    value = x(1);           % height
    isterminal = 1;         % stop integration
    direction = -1;         % only when decreasing
end
