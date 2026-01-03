function [optimal_thrust, cost_history] = trajectory_optimization()
% TRAJECTORY_OPTIMIZATION Optimizes landing trajectory using convex optimization
%
% Mathematical Model (Semester 2 - Gradient & Hessian):
%   Minimize: J = sum(u_k^2)  (fuel consumption)
%   Newton's method: u_{k+1} = u_k - H^{-1} * grad(J)
%   Gradient: grad(J) = 2*u
%   Hessian: H = 2*I

    N = 100;  % number of time steps
    u = randn(N, 1) * 1000;  % initial thrust guess
    cost_history = zeros(50, 1);
    
    % Newton's method for optimization
    for iter = 1:50
        % Compute gradient and Hessian
        grad = 2 * u;
        H = 2 * eye(N);
        
        % Newton update
        u = u - H \ grad;
        
        % Compute cost
        cost_history(iter) = sum(u.^2);
    end
    
    optimal_thrust = u;
    
    % Plot optimization convergence
    figure('Name', 'Trajectory Optimization');
    
    subplot(1,2,1);
    plot(1:50, cost_history, 'b-', 'LineWidth', 2);
    xlabel('Iteration'); ylabel('Cost');
    title('Optimization Convergence');
    grid on;
    
    subplot(1,2,2);
    plot(optimal_thrust, 'r-', 'LineWidth', 2);
    xlabel('Time Step'); ylabel('Optimal Thrust (N)');
    title('Optimized Thrust Profile');
    grid on;
    
    saveas(gcf, 'results/trajectory_optimization.png');
end
