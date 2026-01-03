function [T_heat, x_grid, t_grid] = heat_equation_solver()
% HEAT_EQUATION_SOLVER Solves 1D heat equation for engine thermal analysis
%
% Mathematical Model (Semester 3 - PDE):
%   ∂T/∂t = k * ∂²T/∂x²
%   Finite difference: T_i^{n+1} = T_i^n + α(T_{i+1}^n - 2T_i^n + T_{i-1}^n)

    Nx = 50;        % spatial points
    Nt = 200;       % time steps
    k = 0.1;        % thermal diffusivity
    dx = 1/Nx;      % spatial step
    dt = 0.01;      % time step
    alpha = k*dt/(dx^2);
    
    % Initialize temperature matrix
    T_heat = zeros(Nx, Nt);
    T_heat(:, 1) = sin(pi*(0:Nx-1)*dx);  % initial condition
    T_heat(1, :) = 0;    % boundary condition
    T_heat(Nx, :) = 0;   % boundary condition
    
    % Solve using finite difference method
    for n = 1:Nt-1
        for i = 2:Nx-1
            T_heat(i, n+1) = T_heat(i, n) + alpha*(T_heat(i+1, n) - 2*T_heat(i, n) + T_heat(i-1, n));
        end
    end
    
    x_grid = (0:Nx-1)*dx;
    t_grid = (0:Nt-1)*dt;
    
    % Plot heat distribution
    figure('Name', 'Heat Equation Solution');
    imagesc(t_grid, x_grid, T_heat);
    colorbar;
    xlabel('Time (s)'); ylabel('Position (m)');
    title('Engine Temperature Distribution');
    
    saveas(gcf, 'results/heat_distribution.png');
end
