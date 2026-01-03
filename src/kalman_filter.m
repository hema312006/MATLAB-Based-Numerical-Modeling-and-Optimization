function [x_filtered, x_measured] = kalman_filter(X_sim, T_sim)
% KALMAN_FILTER Applies Kalman filter for state estimation
%
% Mathematical Model (Semester 3 - Kalman Filtering):
%   Predict: x_hat = A*x_hat + B*u
%   Update: K = P*H'/(H*P*H' + R)
%           x_hat = x_hat + K*(z - H*x_hat)

    dt = mean(diff(T_sim));
    A = [1, dt; 0, 1];
    B = [0; dt];
    H = [1, 0];
    Q = 0.1 * eye(2);
    R = 5;
    
    x = [X_sim(1,1); X_sim(1,2)];
    P = eye(2);
    
    N = length(T_sim);
    x_filtered = zeros(N, 2);
    x_measured = zeros(N, 2);
    
    for k = 1:N
        % Predict
        x = A * x;
        P = A * P * A' + Q;
        
        % Measurement with noise
        z = X_sim(k,1) + randn * 5;
        x_measured(k,:) = [z, X_sim(k,2)];
        
        % Update
        K = P * H' / (H * P * H' + R);
        x = x + K * (z - H * x);
        P = (eye(2) - K * H) * P;
        
        x_filtered(k,:) = x';
    end
    
    % Plot results
    figure('Name', 'Kalman Filter', 'Position', [100 100 1200 400]);
    
    subplot(1,2,1);
    plot(T_sim, X_sim(:,1), 'b-', 'LineWidth', 2); hold on;
    plot(T_sim, x_measured(:,1), 'r.', 'MarkerSize', 5);
    plot(T_sim, x_filtered(:,1), 'g-', 'LineWidth', 2);
    xlabel('Time (s)'); ylabel('Height (m)');
    legend('True', 'Measured', 'Filtered');
    title('Kalman Filter - Height');
    grid on;
    
    subplot(1,2,2);
    error = abs(X_sim(:,1) - x_filtered(:,1));
    plot(T_sim, error, 'k-', 'LineWidth', 2);
    xlabel('Time (s)'); ylabel('Error (m)');
    title('Estimation Error');
    grid on;
    
    saveas(gcf, 'results/kalman_filter.png');
end
