function [landing_errors, success_rate] = monte_carlo_sim(N_runs)
% MONTE_CARLO_SIM Runs Monte Carlo simulations for uncertainty analysis
%
% Mathematical Model (Semester 1 - Monte Carlo):
%   Random wind: w ~ N(0, σ²)
%   Run N simulations with random perturbations
%   Analyze landing error distribution

    landing_errors = zeros(N_runs, 1);
    success_count = 0;
    success_threshold = 5;  % meters
    
    for i = 1:N_runs
        % Random perturbations
        wind = randn * 10;
        thrust_noise = randn * 100;
        
        % Simplified landing simulation
        h0 = 1000 + randn * 50;
        v0 = -50 + randn * 5;
        
        % Simple dynamics
        t_land = sqrt(2*h0/9.81);
        v_land = v0 - 9.81*t_land + wind*0.1 + thrust_noise*0.01;
        
        landing_errors(i) = abs(v_land);
        
        if landing_errors(i) < success_threshold
            success_count = success_count + 1;
        end
    end
    
    success_rate = success_count / N_runs;
    
    % Plot results
    figure('Name', 'Monte Carlo Analysis');
    
    subplot(1,2,1);
    histogram(landing_errors, 50, 'Normalization', 'probability');
    xlabel('Landing Error (m/s)'); ylabel('Probability');
    title('Landing Error Distribution');
    grid on;
    
    subplot(1,2,2);
    plot(landing_errors, 'b.', 'MarkerSize', 3);
    yline(success_threshold, 'r--', 'LineWidth', 2);
    xlabel('Simulation Run'); ylabel('Landing Error (m/s)');
    title(sprintf('Success Rate: %.1f%%', success_rate*100));
    grid on;
    
    saveas(gcf, 'results/monte_carlo.png');
end
