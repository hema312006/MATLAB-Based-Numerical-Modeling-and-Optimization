function [eigenvalues, singular_values, stability_margin] = stability_analysis(X_sim)
% STABILITY_ANALYSIS Performs eigenvalue and SVD analysis for system stability
%
% Mathematical Model (Semester 2 - Linear Algebra):
%   Linearized system: dx/dt = A*x
%   SVD: A = U*Σ*V^T
%   Stability from eigenvalues of A

    % Create linearized system matrix (Jacobian)
    A = [-0.1, 1; -9.81, -0.5];  % simplified linearization
    
    % Eigenvalue analysis
    eigenvalues = eig(A);
    
    % SVD analysis
    [U, S, V] = svd(A);
    singular_values = diag(S);
    
    % Stability margin (max real part of eigenvalues)
    stability_margin = max(real(eigenvalues));
    
    % Plot results
    figure('Name', 'Stability Analysis', 'Position', [100 100 1200 400]);
    
    subplot(1,3,1);
    plot(real(eigenvalues), imag(eigenvalues), 'ro', 'MarkerSize', 10, 'LineWidth', 2);
    hold on;
    xline(0, 'k--', 'LineWidth', 1.5);
    xlabel('Real Part'); ylabel('Imaginary Part');
    title('Eigenvalue Plot');
    grid on;
    
    subplot(1,3,2);
    bar(singular_values);
    xlabel('Index'); ylabel('Singular Value');
    title('Singular Values (SVD)');
    grid on;
    
    subplot(1,3,3);
    plot(X_sim(:,1), X_sim(:,2), 'b-', 'LineWidth', 2);
    xlabel('Height (m)'); ylabel('Velocity (m/s)');
    title('Phase Portrait');
    grid on;
    
    saveas(gcf, 'results/stability_analysis.png');
end
